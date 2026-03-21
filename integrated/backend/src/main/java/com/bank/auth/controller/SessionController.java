package com.bank.auth.controller;

import com.bank.auth.dto.QrSessionRequest;
import com.bank.auth.service.SessionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/auth/session")
public class SessionController {


    @Autowired
    private SessionService sessionService;

    @PostMapping("/fetch")
    public Map<String,String> fetch(@RequestBody QrSessionRequest req){
        return sessionService.fetch(req);
    }

}
