package com.bank.auth.controller;

import com.bank.auth.dto.otp.OtpInitRequest;
import com.bank.auth.dto.otp.OtpValidateRequest;
import com.bank.auth.service.OtpService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/auth/otp")
public class OtpController {

    @Autowired
    private OtpService otpService;

    /**
     * Step 9-10 (sequence diagram):
     * Client posts identifyToken + journeyId → OTP sent to mobile.
     */
    @PostMapping("/init")
    public Map<String, Object> init(@RequestBody OtpInitRequest req) {
        return otpService.init(req);
    }

    /**
     * Step 11-12 (sequence diagram):
     * Client posts sessionToken + journeyId + otp → validates OTP.
     * On success session moves to APPROVED.
     * Client then calls /api/v1/user/details/fetch (step 13) with the JWT
     * obtained from /api/v1/auth/session/fetch (authId = sessionToken).
     */
    @PostMapping("/validate")
    public Map<String, Object> validate(@RequestBody OtpValidateRequest req) {
        return otpService.validate(req);
    }
}
