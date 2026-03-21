package com.bank.auth.dto;

public class QrRequest {

    private String journeyId;
    private String journeyName;
    private String deviceId;

    public String getJourneyId() { return journeyId; }
    public String getJourneyName() { return journeyName; }
    public String getDeviceId() { return deviceId; }

    public void setJourneyId(String journeyId) { this.journeyId = journeyId; }
    public void setJourneyName(String journeyName) { this.journeyName = journeyName; }
    public void setDeviceId(String deviceId) { this.deviceId = deviceId; }
}
