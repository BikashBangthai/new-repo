package com.bank.auth.dto;

public class AuthData {

    private String journeyId;
    private String tokenType;
    private long expiresIn;
    private String journeyName;

    public AuthData(String journeyId, long expiresIn, String journeyName) {
        this.journeyId = journeyId;
        this.tokenType = "Bearer";
        this.expiresIn = expiresIn;
        this.journeyName = journeyName;
    }

    public String getJourneyId() { return journeyId; }
    public String getTokenType() { return tokenType; }
    public long getExpiresIn() { return expiresIn; }
    public String getJourneyName() { return journeyName; }
}
