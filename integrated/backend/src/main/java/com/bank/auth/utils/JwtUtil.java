package com.bank.auth.utils;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import jakarta.annotation.PostConstruct;
import java.security.Key;
import java.util.Date;

@Component
public class JwtUtil {

    @Value("${jwt.secret}")
    private String secret;

    @Value("${jwt.expiration}")
    private long expiration;

    private Key key;

    @PostConstruct
    public void init() {
        key = Keys.hmacShaKeyFor(secret.getBytes());
    }

    public String generateToken(Long customerId, String authId, String authType) {

        return Jwts.builder()
                .setSubject(String.valueOf(customerId))
                .claim("authId", authId)
                .claim("authType", authType)
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + expiration))
                .signWith(key, SignatureAlgorithm.HS256)
                .compact();
    }

    public String generateIdentifyToken(Long customerId){

    return Jwts.builder()
            .setSubject(String.valueOf(customerId))
            .claim("type", "IDENTIFY")
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + 2 * 60 * 1000))
            .signWith(key, SignatureAlgorithm.HS256)
            .compact();
}

    public Claims extractClaims(String token) {
        return Jwts.parserBuilder()
                .setSigningKey(key)
                .build()
                .parseClaimsJws(token)
                .getBody();
    }

    public Long extractCustomerId(String token) {
        return Long.parseLong(extractClaims(token).getSubject());
    }

    public String extractAuthType(String token) {
        return extractClaims(token).get("authType", String.class);
    }

    public String extractAuthId(String token) {
        return extractClaims(token).get("authId", String.class);
    }
}
