package com.bank.auth.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Version;

/**
 * Stores OTP session state.
 * Follows the same structural pattern as AuthSession / QrToken.
 * One row per /otp/init call; expires after 1799 seconds (journeyId window).
 */
@Entity
@Table(name = "otp_session")
public class OtpSession {

    @Id
    private String sessionToken;

    private Long   customerId;
    private String phoneNumber;
    private String journeyId;
    private String status;           // INITIATED | APPROVED | EXPIRED | USED

    /* hashed OTP (SHA-256 hex) — never store plain-text */
    private String otpHash;

    private long   createdAt;
    private long   expiresAt;        // OTP itself: +120 s  (re-send window)
    private long   journeyExpiresAt; // Journey:    +1799 s

    @Version
    private Long version;

    public OtpSession() {}

    public String getSessionToken()              { return sessionToken; }
    public void   setSessionToken(String v)      { this.sessionToken = v; }

    public Long   getCustomerId()                { return customerId; }
    public void   setCustomerId(Long v)          { this.customerId = v; }

    public String getPhoneNumber()               { return phoneNumber; }
    public void   setPhoneNumber(String v)       { this.phoneNumber = v; }

    public String getJourneyId()                 { return journeyId; }
    public void   setJourneyId(String v)         { this.journeyId = v; }

    public String getStatus()                    { return status; }
    public void   setStatus(String v)            { this.status = v; }

    public String getOtpHash()                   { return otpHash; }
    public void   setOtpHash(String v)           { this.otpHash = v; }

    public long   getCreatedAt()                 { return createdAt; }
    public void   setCreatedAt(long v)           { this.createdAt = v; }

    public long   getExpiresAt()                 { return expiresAt; }
    public void   setExpiresAt(long v)           { this.expiresAt = v; }

    public long   getJourneyExpiresAt()          { return journeyExpiresAt; }
    public void   setJourneyExpiresAt(long v)    { this.journeyExpiresAt = v; }

    public Long   getVersion()                   { return version; }
    public void   setVersion(Long v)             { this.version = v; }
}
