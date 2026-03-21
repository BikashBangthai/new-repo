package com.bank.auth.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.bank.auth.entity.QrToken;

public interface QrRepository extends JpaRepository<QrToken, String> {


}