package com.bank.auth.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bank.auth.entity.Customer;

import java.util.Optional;

public interface CustomerRepository extends JpaRepository<Customer, Long> {

    Optional<Customer> findByPhoneNumber(String phoneNumber);

}
