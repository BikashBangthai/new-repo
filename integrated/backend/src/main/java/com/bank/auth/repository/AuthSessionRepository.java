package com.bank.auth.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bank.auth.entity.AuthSession;

public interface AuthSessionRepository extends JpaRepository<AuthSession, String> {
}
