package com.bank.auth.dto;

public class Status {

    private String code;
    private String message;

    public Status(String code, String message) {
        this.code = code;
        this.message = message;
    }

    public String getCode() { return code; }
    public String getMessage() { return message; }
}
