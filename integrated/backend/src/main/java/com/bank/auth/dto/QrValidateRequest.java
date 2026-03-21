package com.bank.auth.dto;

public class QrValidateRequest {

    private String qrId;
    private String journeyId;

    public String getQrId() { return qrId; }
    public void setQrId(String qrId) { this.qrId = qrId; }

    public String getJourneyId() { return journeyId; }
    public void setJourneyId(String journeyId) { this.journeyId = journeyId; }
}