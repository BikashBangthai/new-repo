package com.bank.auth.service;

import com.bank.auth.constants.OtpStatus;
import com.bank.auth.constants.SessionStatus;
import com.bank.auth.constants.TokenStatus;
import com.bank.auth.dto.QrSessionRequest;
import com.bank.auth.entity.AuthSession;
import com.bank.auth.entity.Customer;
import com.bank.auth.entity.OtpSession;
import com.bank.auth.entity.QrToken;
import com.bank.auth.repository.AuthSessionRepository;
import com.bank.auth.repository.CustomerRepository;
import com.bank.auth.repository.OtpSessionRepository;
import com.bank.auth.repository.QrRepository;
import com.bank.auth.utils.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Map;
import java.util.Optional;

@Service
public class SessionService {

    @Autowired
    private QrRepository qrRepository;

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private AuthSessionRepository authSessionRepository;

    @Autowired
    private OtpSessionRepository otpSessionRepository;

    @Autowired
    private CustomerRepository customerRepository;


    public Map<String, String> fetch(QrSessionRequest req) {

        String authId = req.getAuthId(); // unified id for QR + WhatsApp + OTP

        long now = Instant.now().getEpochSecond();

        // 1️⃣ Try QR flow
        Optional<QrToken> qrOpt = qrRepository.findById(authId);

        if (qrOpt.isPresent()) {

            QrToken token = qrOpt.get();

            if (token.getJourneyId() == null || !token.getJourneyId().equals(req.getJourneyId())) {
                return Map.of("status", "INVALID_JOURNEY");
            }

            if (now > token.getExpiresAt()) {
                token.setStatus(TokenStatus.EXPIRED);
                qrRepository.save(token);
                return Map.of("status", "EXPIRED");
            }

            if (TokenStatus.USED.equals(token.getApprovalStatus())) {
                return Map.of("status", "USED");
            }

            if (TokenStatus.APPROVED.equals(token.getApprovalStatus())) {

                try {
                    token.setApprovalStatus(TokenStatus.USED);
                    qrRepository.save(token);  // only ONE concurrent caller succeeds
                } catch (Exception e) {
                    return Map.of("status", "USED");
                }

                Optional<Customer> customerOpt =
                        customerRepository.findById(token.getCustomerId());

                if (customerOpt.isEmpty()) {
                    return Map.of("status", "INVALID_CUSTOMER");
                }

                Customer c = customerOpt.get();

                String jwt = jwtUtil.generateToken(
                        c.getCustomerId(),
                        token.getQrId(),
                        "QR"
                );

                return Map.of("status", "APPROVED", "token", jwt);
            }

            if (TokenStatus.REJECTED.equals(token.getApprovalStatus())) {
                return Map.of("status", "REJECTED");
            }

            return Map.of("status", "PENDING");
        }

        // 2️⃣ Try WhatsApp flow
        Optional<AuthSession> sessionOpt = authSessionRepository.findById(authId);

        if (sessionOpt.isPresent()) {

            AuthSession session = sessionOpt.get();

            if (session.getJourneyId() == null || !session.getJourneyId().equals(req.getJourneyId())) {
                return Map.of("status", "INVALID_JOURNEY");
            }

            if (now > session.getExpiresAt()) {
                session.setStatus(SessionStatus.EXPIRED);
                authSessionRepository.save(session);
                return Map.of("status", "EXPIRED");
            }

            if (SessionStatus.APPROVED.equals(session.getStatus())) {

                try {
                    session.setStatus(SessionStatus.USED);
                    authSessionRepository.save(session);
                } catch (Exception e) {
                    return Map.of("status", "USED");
                }

                Optional<Customer> customerOpt =
                        customerRepository.findById(session.getCustomerId());

                if (customerOpt.isEmpty()) {
                    return Map.of("status", "INVALID_CUSTOMER");
                }

                Customer c = customerOpt.get();

                String jwt = jwtUtil.generateToken(
                        c.getCustomerId(),
                        session.getSessionToken(),
                        "WHATSAPP"
                );

                return Map.of("status", "APPROVED", "token", jwt);
            }

            if (SessionStatus.REJECTED.equals(session.getStatus())) {
                return Map.of("status", "REJECTED");
            }

            return Map.of("status", "PENDING");
        }

        // 3️⃣ Try OTP flow
        Optional<OtpSession> otpOpt = otpSessionRepository.findById(authId);

        if (otpOpt.isPresent()) {

            OtpSession otpSession = otpOpt.get();

            if (otpSession.getJourneyId() == null || !otpSession.getJourneyId().equals(req.getJourneyId())) {
                return Map.of("status", "INVALID_JOURNEY");
            }

            if (now > otpSession.getJourneyExpiresAt()) {
                otpSession.setStatus(OtpStatus.EXPIRED);
                otpSessionRepository.save(otpSession);
                return Map.of("status", "JOURNEY_EXPIRED");
            }

            if (now > otpSession.getExpiresAt()) {
                otpSession.setStatus(OtpStatus.EXPIRED);
                otpSessionRepository.save(otpSession);
                return Map.of("status", "EXPIRED");
            }

            if (OtpStatus.USED.equals(otpSession.getStatus())) {
                return Map.of("status", "USED");
            }

            if (OtpStatus.APPROVED.equals(otpSession.getStatus())) {

                try {
                    otpSession.setStatus(OtpStatus.USED);
                    otpSessionRepository.save(otpSession); // only ONE concurrent caller succeeds
                } catch (Exception e) {
                    return Map.of("status", "USED");
                }

                Optional<Customer> customerOpt =
                        customerRepository.findById(otpSession.getCustomerId());

                if (customerOpt.isEmpty()) {
                    return Map.of("status", "INVALID_CUSTOMER");
                }

                Customer c = customerOpt.get();

                String jwt = jwtUtil.generateToken(
                        c.getCustomerId(),
                        otpSession.getSessionToken(),
                        "OTP"
                );

                return Map.of("status", "APPROVED", "token", jwt);
            }

            return Map.of("status", "PENDING");
        }

        // 4️⃣ Nothing found across all three flows
        return Map.of("status", "INVALID");
    }
}
