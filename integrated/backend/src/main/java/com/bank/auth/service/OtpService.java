package com.bank.auth.service;

import com.bank.auth.constants.OtpStatus;
import com.bank.auth.dto.otp.OtpInitRequest;
import com.bank.auth.dto.otp.OtpValidateRequest;
import com.bank.auth.entity.Customer;
import com.bank.auth.entity.OtpSession;
import com.bank.auth.repository.CustomerRepository;
import com.bank.auth.repository.OtpSessionRepository;
import com.bank.auth.utils.JwtUtil;
import com.bank.auth.utils.SessionTokenUtil;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Value;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Instant;
import java.util.Map;
import java.util.Optional;

@Service
public class OtpService {

    private static final long OTP_TTL_SECONDS     = 120L;
    private static final long JOURNEY_TTL_SECONDS = 1799L;

    // ✅ NEW API URL
    private static final String FAST2SMS_URL = "https://www.fast2sms.com/dev/bulkV2";

    @Value("${fast2sms.api.key}")
    private String fast2smsApiKey;

    @Autowired
    private OtpSessionRepository otpSessionRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private SessionTokenUtil tokenUtil;

    @Autowired
    private JwtUtil jwtUtil;

    // ================= INIT =================
    public Map<String, Object> init(OtpInitRequest req) {

        long now = Instant.now().getEpochSecond();

        // 1. Validate identifyToken
        Claims claims;
        try {
            claims = jwtUtil.extractClaims(req.getIdentifyToken());
        } catch (Exception e) {
            return Map.of("status", "INVALID_IDENTIFY_TOKEN");
        }

        if (!"IDENTIFY".equals(claims.get("type", String.class))) {
            return Map.of("status", "INVALID_TOKEN_TYPE");
        }

        Long customerId = Long.parseLong(claims.getSubject());

        Optional<Customer> customerOpt = customerRepository.findById(customerId);
        if (customerOpt.isEmpty()) {
            return Map.of("status", "INVALID_CUSTOMER");
        }

        Customer c = customerOpt.get();

        if (req.getJourneyId() == null || req.getJourneyId().isBlank()) {
            return Map.of("status", "INVALID_JOURNEY");
        }

        // 2. Generate OTP
        String plainOtp = generateOtp();
        String otpHash  = sha256Hex(plainOtp);

        // ✅ SEND SMS  (also always printed to console for local dev)
        System.out.println("==================================================");
        System.out.println("  OTP for " + c.getPhoneNumber() + " : " + plainOtp);
        System.out.println("==================================================");
        try {
            sendOtpViaSms(c.getPhoneNumber(), plainOtp);
        } catch (Exception e) {
            // SMS failure is logged but does NOT block the flow in dev mode
            System.out.println("SMS not delivered (dev mode): " + e.getMessage());
        }

        // 3. Create session
        String sessionToken = tokenUtil.generate();
        long otpExpiresAt = now + OTP_TTL_SECONDS;
        long journeyExpiresAt = now + JOURNEY_TTL_SECONDS;

        OtpSession session = new OtpSession();
        session.setSessionToken(sessionToken);
        session.setCustomerId(customerId);
        session.setPhoneNumber(c.getPhoneNumber());
        session.setJourneyId(req.getJourneyId());
        session.setStatus(OtpStatus.INITIATED);
        session.setOtpHash(otpHash);
        session.setCreatedAt(now);
        session.setExpiresAt(otpExpiresAt);
        session.setJourneyExpiresAt(journeyExpiresAt);

        otpSessionRepository.save(session);

        return Map.of(
                "status", "OTP_SENT",
                "sessionToken", sessionToken,
                "expiresAt", otpExpiresAt,
                "journeyExpiresAt", journeyExpiresAt
                
        );
    }

    // ================= VALIDATE =================
    public Map<String, Object> validate(OtpValidateRequest req) {

        Optional<OtpSession> optional = otpSessionRepository.findById(req.getSessionToken());
        if (optional.isEmpty()) {
            return Map.of("status", "INVALID");
        }

        OtpSession session = optional.get();

        if (!session.getJourneyId().equals(req.getJourneyId())) {
            return Map.of("status", "INVALID_JOURNEY");
        }

        long now = Instant.now().getEpochSecond();

        if (now > session.getJourneyExpiresAt()) {
            session.setStatus(OtpStatus.EXPIRED);
            otpSessionRepository.save(session);
            return Map.of("status", "JOURNEY_EXPIRED");
        }

        if (now > session.getExpiresAt()) {
            session.setStatus(OtpStatus.EXPIRED);
            otpSessionRepository.save(session);
            return Map.of("status", "OTP_EXPIRED");
        }

        if (!OtpStatus.INITIATED.equals(session.getStatus())) {
            return Map.of("status", "INVALID_STATE");
        }

        String submittedHash = sha256Hex(req.getOtp());

        if (!submittedHash.equals(session.getOtpHash())) {
            return Map.of("status", "INVALID_OTP");
        }

        session.setStatus(OtpStatus.APPROVED);
        otpSessionRepository.save(session);

        Optional<Customer> custOpt = customerRepository.findById(session.getCustomerId());
        if (custOpt.isPresent()) {
            Customer cu = custOpt.get();
            return Map.of("status","OTP_VALIDATED","customerId",cu.getCustomerId().toString(),"name",cu.getName(),"phoneNumber",cu.getPhoneNumber());
        }
        return Map.of("status", "OTP_VALIDATED");
    }

    // ================= HELPERS =================

    private String generateOtp() {
        SecureRandom rng = new SecureRandom();
        return String.valueOf(100000 + rng.nextInt(900000));
    }

    private String sha256Hex(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    // ================= SMS =================
    private void sendOtpViaSms(String phoneNumber, String otp)
            throws IOException, InterruptedException {

        String body = "message=Your OTP is " + otp +
                      "&language=english" +
                      "&route=q" +
                      "&numbers=" + phoneNumber;

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(FAST2SMS_URL))
                .header("authorization", fast2smsApiKey)
                .header("Content-Type", "application/x-www-form-urlencoded")
                .POST(HttpRequest.BodyPublishers.ofString(body))
                .build();

        HttpResponse<String> response = HttpClient.newHttpClient()
                .send(request, HttpResponse.BodyHandlers.ofString());

        System.out.println("SMS STATUS: " + response.statusCode());
        System.out.println("SMS BODY: " + response.body());

        if (response.statusCode() != 200 || !response.body().contains("\"return\":true")) {
            throw new IOException("SMS FAILED: " + response.body());
        }
    }
}