package com.bank.auth.repository;

import com.bank.auth.entity.OtpSession;
import org.springframework.data.jpa.repository.JpaRepository;

public interface OtpSessionRepository extends JpaRepository<OtpSession, String> {
}
