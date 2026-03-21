package com.bank.auth.controller;

import com.bank.auth.dto.AuthResponse;
import com.bank.auth.dto.*;

import com.bank.auth.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {

    @Autowired
    private AuthService authService;

    @PostMapping("/init")
    public ResponseEntity<AuthResponse> init(
            @RequestHeader("journeyName") String journeyName){

        return ResponseEntity.ok(authService.init(journeyName));
    }
}
