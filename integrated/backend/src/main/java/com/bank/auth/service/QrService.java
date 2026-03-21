package com.bank.auth.service;

import com.bank.auth.constants.TokenStatus;
import com.bank.auth.dto.QrApproveRequest;
import com.bank.auth.dto.QrRequest;
import com.bank.auth.dto.QrValidateRequest;
import com.bank.auth.entity.Customer;
import com.bank.auth.entity.QrToken;
import com.bank.auth.repository.CustomerRepository;
import com.bank.auth.repository.QrRepository;
import com.bank.auth.utils.GeoUtil;
import com.bank.auth.utils.QrUtil;

import jakarta.servlet.http.HttpServletRequest;

import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.orm.ObjectOptimisticLockingFailureException;
import org.springframework.stereotype.Service;
import org.springframework.web.util.UriComponentsBuilder;

import java.time.Instant;
import java.util.*;

@Service
public class QrService {

    @Value("${app.deeplink.base-url}")
    private String baseUrl;
    @Value("${app.qr.expiration}")
    private long qrExpiration;
    @Value("${app.journey.expiration}")
    private long journeyExpiration;
    @Autowired
    private QrRepository qrRepository;

    @Autowired
    private CustomerRepository customerRepository;

    public Map<String,Object> generate(
            QrRequest req,
            String ua,
            HttpServletRequest request
    ) throws Exception {

        long now = Instant.now().getEpochSecond();

        String qrId = UUID.randomUUID().toString();

        long qrExpiresAt = now + qrExpiration;
        long journeyExpiresAt = now + journeyExpiration;

        String ip = getClientIp(request);

        String location;

        if (isPrivateIp(ip)) {
            location = "Internal Network";
        } else {
            location = GeoUtil.getLocationFromIp(ip);
        }


        String deepLinkUrl = UriComponentsBuilder.fromUriString(baseUrl)
                .path("/qr/scan")
                .queryParam("qrId", qrId)
                .queryParam("User-Agent", ua)
                .queryParam("journeyId", req.getJourneyId())
                .queryParam("journeyName", req.getJourneyName())
                .toUriString();

        QrToken token = new QrToken();

        token.setQrId(qrId);
        token.setJourneyId(req.getJourneyId());
        token.setJourneyName(req.getJourneyName());
        token.setCreatedAt(now);
        token.setExpiresAt(qrExpiresAt);
        token.setJourneyExpiresAt(journeyExpiresAt);
        token.setUserAgent(ua);
        token.setDeviceId(req.getDeviceId());
        token.setLocation(location);
        token.setTokenType("Bearer");
        token.setAuthType("Qr-Auth");
        token.setStatus(TokenStatus.VALID);
        token.setApprovalStatus(TokenStatus.PENDING);

        qrRepository.save(token);

        Map<String,Object> payload = Map.of(
                "qrId", qrId,
                "qrCreatedAt", now,
                "qrExpiresAt", qrExpiresAt,
                "journeyId", req.getJourneyId(),
                "journeyName", req.getJourneyName(),
                "tokenType", "Bearer",
                "authType", "Qr-Auth",
                "userAgent", ua,
                "qrIdStatus", token.getStatus()
        );

        String qrBase64 = QrUtil.generateBase64(deepLinkUrl);

        return Map.of(
                "data", payload,
                "qrBase64", qrBase64
        );


    }

    public Map<String,Object> validate(QrValidateRequest req){

        Optional<QrToken> optional = qrRepository.findById(req.getQrId());

        if(optional.isEmpty()){
            return Map.of("status","INVALID");
        }

        QrToken token = optional.get();

        if(!token.getJourneyId().equals(req.getJourneyId())){
            return Map.of("status","INVALID_JOURNEY");
        }

        long now = Instant.now().getEpochSecond();

        if(now > token.getJourneyExpiresAt()){
            return Map.of("status","JOURNEY_EXPIRED");
        }

        if(now > token.getExpiresAt()){

            token.setStatus(TokenStatus.EXPIRED);
            qrRepository.save(token);

            return Map.of("status","EXPIRED");
        }

        if(!token.getStatus().equals(TokenStatus.VALID)){
            return Map.of("status","USED");
        }

        String deviceId = token.getDeviceId();

        if(deviceId == null || deviceId.isBlank()){
            deviceId = "UNKNOWN";
        }

        Map<String,Object> res = new HashMap<>();

        res.put("status","VALID");
        res.put("journeyName",token.getJourneyName());
        res.put("userAgent",token.getUserAgent());
        res.put("deviceId",deviceId);
        res.put("location",token.getLocation());
        res.put("createdAt",token.getCreatedAt());
        res.put("expiresAt",token.getExpiresAt());

        return res;
    }

    @Transactional
    public Map<String,String> approve(QrApproveRequest req) {

        Optional<QrToken> optional = qrRepository.findById(req.getQrId());

        if (optional.isEmpty()) {
            return Map.of("status", "INVALID_QR");
        }

        QrToken token = optional.get();

        if (!token.getJourneyId().equals(req.getJourneyId())) {
            return Map.of("status", "INVALID_JOURNEY");
        }

        long now = Instant.now().getEpochSecond();

        if (now > token.getJourneyExpiresAt()) {
            return Map.of("status", "JOURNEY_EXPIRED");
        }

        if (now > token.getExpiresAt()) {
            token.setStatus(TokenStatus.EXPIRED);
            qrRepository.save(token);
            return Map.of("status", "EXPIRED");
        }

        if (!TokenStatus.PENDING.equals(token.getApprovalStatus())) {
            return Map.of("status", "ALREADY_DECIDED");
        }

        Optional<Customer> customer =
                customerRepository.findById(req.getCustomerId());

        if (customer.isEmpty()) {
            return Map.of("status", "INVALID_CUSTOMER");
        }

        try {

            if (req.isApproved()) {
                token.setApprovalStatus(TokenStatus.APPROVED);
            } else {
                token.setApprovalStatus(TokenStatus.REJECTED);
            }

            token.setCustomerId(req.getCustomerId());
            token.setStatus(TokenStatus.USED);

            qrRepository.save(token);

            return Map.of("status", token.getApprovalStatus());

        } catch (ObjectOptimisticLockingFailureException ex) {

            return Map.of("status", "ALREADY_DECIDED");
        }
    }


    private String getClientIp(HttpServletRequest request) {

        String ip = request.getHeader("X-Forwarded-For");

        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("Proxy-Client-IP");
        }

        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("WL-Proxy-Client-IP");
        }

        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }

        if (ip != null && ip.contains(",")) {
            ip = ip.split(",")[0].trim();
        }

        return ip;
    }

    private boolean isPrivateIp(String ip) {

        return ip.startsWith("10.")
                || ip.startsWith("192.168.")
                || ip.startsWith("172.")
                || ip.equals("127.0.0.1")
                || ip.equals("0:0:0:0:0:0:0:1");
    }
}
