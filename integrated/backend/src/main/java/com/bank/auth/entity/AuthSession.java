package com.bank.auth.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Version;

@Entity
public class AuthSession {

  @Id
  private String sessionToken;

  private String phoneNumber;
  private String status;
  private Long customerId;
  private long createdAt;
  private long expiresAt;
  private String journeyId;
  private String device;
  private String location;
  private Long journeyExpiresAt;

  @Version
  private Long version;

  public String getDevice() {
    return device;
  }

  public void setDevice(String device) {
    this.device = device;
  }

  public String getLocation() {
    return location;
  }

  public void setLocation(String location) {
    this.location = location;
  }


  public String getSessionToken() {
    return sessionToken;
  }

  public void setSessionToken(String sessionToken) {
    this.sessionToken = sessionToken;
  }

  public String getPhoneNumber() {
    return phoneNumber;
  }

  public void setPhoneNumber(String phoneNumber) {
    this.phoneNumber = phoneNumber;
  }


  public String getStatus() {
    return status;
  }

  public void setStatus(String status) {
    this.status = status;
  }

  public Long getCustomerId() {
    return customerId;
  }

  public void setCustomerId(Long customerId) {
    this.customerId = customerId;
  }

  public long getCreatedAt() {
    return createdAt;
  }

  public void setCreatedAt(long createdAt) {
    this.createdAt = createdAt;
  }

  public long getExpiresAt() {
    return expiresAt;
  }

  public void setExpiresAt(long expiresAt) {
    this.expiresAt = expiresAt;
  }

  public String getJourneyId() {
    return journeyId;
  }

    public void setJourneyId(String journeyId) {
      this.journeyId = journeyId;
  }

  public Long getJourneyExpiresAt() {
    return journeyExpiresAt;
}

public void setJourneyExpiresAt(Long journeyExpiresAt) {
    this.journeyExpiresAt = journeyExpiresAt;
}

    public Long getVersion() {return version;}

    public void setVersion(Long version) {this.version = version;}

  public AuthSession(){}
}
