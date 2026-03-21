package com.bank.auth.service;

import com.bank.auth.dto.AuthData;
import com.bank.auth.dto.AuthResponse;
import com.bank.auth.dto.Status;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.UUID;

@Service
public class AuthService {

    @Value("${app.journey.expiration}")
    private long journeyExpiration;

    public AuthResponse init(String journeyName)
    {

        String journeyId = UUID.randomUUID().toString();

        return new AuthResponse(
                new Status("0000","Request succeeded"),
                new AuthData(journeyId, journeyExpiration, journeyName)
        );
    }
}
