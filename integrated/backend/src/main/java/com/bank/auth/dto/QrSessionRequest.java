package com.bank.auth.dto;



public class QrSessionRequest {

    private String authId;
    private String qrId;       // legacy fallback
    private String journeyId;

    public String getAuthId() {
        return authId != null ? authId : qrId;
    }

    public void setAuthId(String authId) {
        this.authId = authId;
    }

    public String getQrId() {
        return qrId;
    }

    public void setQrId(String qrId) {
        this.qrId = qrId;
    }

    public String getJourneyId() {
        return journeyId;
    }

    public void setJourneyId(String journeyId) {
        this.journeyId = journeyId;
    }
}

// public String getAuthId() {
//         return authId != null ? authId : qrId;
//     }
