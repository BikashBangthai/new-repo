package com.bank.auth.dto.whatsapp;

public class WhatsappInitRequest {

    private String journeyId;
    private String identifyToken;

    public String getJourneyId() {
        return journeyId;
    }

    public void setJourneyId(String journeyId) {
        this.journeyId = journeyId;
    }

    public String getIdentifyToken() {
        return identifyToken;
    }

    public void setIdentifyToken(String identifyToken) {
        this.identifyToken = identifyToken;
    }
}
