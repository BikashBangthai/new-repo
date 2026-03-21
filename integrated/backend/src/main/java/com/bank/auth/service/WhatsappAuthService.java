package com.bank.auth.service;

import java.time.Instant;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bank.auth.entity.*;
import com.bank.auth.dto.whatsapp.WhatsappInitRequest;
import com.bank.auth.repository.AuthSessionRepository;
import com.bank.auth.repository.CustomerRepository;
import com.bank.auth.utils.GeoUtil;
import com.bank.auth.utils.JwtUtil;
import com.bank.auth.utils.SessionTokenUtil;

import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;

@Service
public class WhatsappAuthService {

    @Autowired
    private AuthSessionRepository sessionRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private SessionTokenUtil tokenUtil;

    @Autowired
    private JwtUtil jwtUtil;

public Map<String,Object> init(WhatsappInitRequest req, String ua, HttpServletRequest request){

    long now = Instant.now().getEpochSecond();

    // 🔥 1. Extract identifyToken
    Claims claims;

    try{
        claims = jwtUtil.extractClaims(req.getIdentifyToken());
    }catch(Exception e){
        return Map.of("status","INVALID_IDENTIFY_TOKEN");
    }

    // 🔥 2. Validate type
    String type = claims.get("type", String.class);

    if(!"IDENTIFY".equals(type)){
        return Map.of("status","INVALID_TOKEN_TYPE");
    }

    // 🔥 3. Get customerId
    Long customerId = Long.parseLong(claims.getSubject());

    // 🔥 4. Fetch customer
    Optional<Customer> customerOpt = customerRepository.findById(customerId);

    if(customerOpt.isEmpty()){
        return Map.of("status","INVALID_CUSTOMER");
    }

    Customer c = customerOpt.get();

    // 🔥 5. Check whatsappEnabled
    if(!c.isWhatsappEnabled()){
        return Map.of("status","WHATSAPP_DISABLED");
    }

    // 🔥 6. Validate journeyId
    if(req.getJourneyId() == null || req.getJourneyId().isBlank()){
        return Map.of("status","INVALID_JOURNEY");
    }

    // 🔥 7. Create session
    String token = tokenUtil.generate();

    long expiresAt = now + 600;
    long journeyExpiresAt = now + 1799;
String ip = getClientIp(request);

String location;

if (ip.startsWith("192.") || ip.startsWith("10.") || ip.startsWith("172.") || ip.equals("127.0.0.1")) {
    location = "Internal Network";
} else {
    location = GeoUtil.getLocationFromIp(ip);
}

if(ua == null) ua = "";
String device =
        ua.contains("Windows") ? "Windows Chrome" :
        ua.contains("Android") ? "Android Phone" :
        ua.contains("iPhone") ? "iPhone" :
        "Unknown Device";



    AuthSession session = new AuthSession();

    session.setSessionToken(token);
    session.setJourneyId(req.getJourneyId());
    session.setCustomerId(customerId);
    session.setPhoneNumber(c.getPhoneNumber());
    session.setStatus("INITIATED");
    session.setDevice(device);        // 👈 ADD
    session.setLocation(location);
    session.setCreatedAt(now);
    session.setExpiresAt(expiresAt);
    session.setJourneyExpiresAt(journeyExpiresAt);

    sessionRepository.save(session);

    return Map.of(
            "status","INITIATED",
            "sessionToken", token,
            "expiresAt", expiresAt
    );
}

public Map<String,Object> validate(String token, String journeyId){

    Optional<AuthSession> optional = sessionRepository.findById(token);

    if(optional.isEmpty()){
        return Map.of("status","INVALID");
    }

    AuthSession session = optional.get();

    // 🔥 journey check
    if(session.getJourneyId() == null || !session.getJourneyId().equals(journeyId)){
    return Map.of("status","INVALID_JOURNEY");
}

    long now = Instant.now().getEpochSecond();

    if (session.getJourneyExpiresAt() != null && now > session.getJourneyExpiresAt()) {
    session.setStatus("EXPIRED");
    sessionRepository.save(session);
    return Map.of("status", "JOURNEY_EXPIRED");
}

    if(now > session.getExpiresAt()){
        session.setStatus("EXPIRED");
        sessionRepository.save(session);
        return Map.of("status","EXPIRED");
    }

    if(!"INITIATED".equals(session.getStatus())){
        return Map.of("status","INVALID_STATE");
    }

    Optional<Customer> customerOpt =
            customerRepository.findById(session.getCustomerId());

    if(customerOpt.isEmpty()){
        return Map.of("status","INVALID_CUSTOMER");
    }

    Customer c = customerOpt.get();

    session.setStatus("VALIDATED");
    sessionRepository.save(session);

    return Map.of(
    "status","VALIDATED",
    "device", session.getDevice(),     // optional
    "location", session.getLocation(), // optional
    "createdAt", session.getCreatedAt()
);
}

public Map<String,String> approve(String token, String journeyId){

    Optional<AuthSession> optional = sessionRepository.findById(token);

    if(optional.isEmpty()){
        return Map.of("status","INVALID");
    }

    AuthSession session = optional.get();

    // 🔥 journey check
    if(session.getJourneyId() == null || !session.getJourneyId().equals(journeyId)){
    return Map.of("status","INVALID_JOURNEY");
}

    long now = Instant.now().getEpochSecond();

    if (session.getJourneyExpiresAt() != null && now > session.getJourneyExpiresAt()) {
    session.setStatus("EXPIRED");
    sessionRepository.save(session);
    return Map.of("status", "JOURNEY_EXPIRED");
}

    if(now > session.getExpiresAt()){
        session.setStatus("EXPIRED");
        sessionRepository.save(session);
        return Map.of("status","EXPIRED");
    }

    if(!"VALIDATED".equals(session.getStatus())){
        return Map.of("status","INVALID_STATE");
    }

    session.setStatus("APPROVED");
    sessionRepository.save(session);

    return Map.of("status","APPROVED");
}

public Map<String,String> deny(String token, String journeyId){

    Optional<AuthSession> optional = sessionRepository.findById(token);

    if(optional.isEmpty()){
        return Map.of("status","INVALID");
    }

    AuthSession session = optional.get();

    if(session.getJourneyId() == null || !session.getJourneyId().equals(journeyId)){
    return Map.of("status","INVALID_JOURNEY");
}

    long now = Instant.now().getEpochSecond();

    if (session.getJourneyExpiresAt() != null && now > session.getJourneyExpiresAt()) {
    session.setStatus("EXPIRED");
    sessionRepository.save(session);
    return Map.of("status", "JOURNEY_EXPIRED");
}

    if(now > session.getExpiresAt()){
        session.setStatus("EXPIRED");
        sessionRepository.save(session);
        return Map.of("status","EXPIRED");
    }

    // 👇 ADD HERE

    if(!"VALIDATED".equals(session.getStatus())){
        return Map.of("status","INVALID_STATE");
    }

    // 👇 THEN this
    session.setStatus("REJECTED");
    sessionRepository.save(session);

    return Map.of("status","REJECTED");
}




public Map<String,String> getStatus(String token, String journeyId){
    Optional<AuthSession> optional = sessionRepository.findById(token);
    if(optional.isEmpty()) return Map.of("status","INVALID");
    AuthSession session = optional.get();
    if(session.getJourneyId() == null || !session.getJourneyId().equals(journeyId))
        return Map.of("status","INVALID_JOURNEY");
    String currentStatus = session.getStatus();
    System.out.println(">>> STATUS POLL: token=" + token.substring(0,8) + "... status=" + currentStatus);
    return Map.of("status", currentStatus);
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

}
