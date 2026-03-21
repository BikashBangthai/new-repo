package com.bank.auth.utils;

import java.util.UUID;

import org.springframework.stereotype.Component;

@Component
public class SessionTokenUtil {

    public String generate(){
        return UUID.randomUUID().toString();
    }
}
