package com.bank.auth.dto;

public class AuthResponse {

    private Status status;
    private AuthData data;

    public AuthResponse(Status status, AuthData data) {
        this.status = status;
        this.data = data;
    }

    public Status getStatus() { return status; }
    public AuthData getData() { return data; }
}
