package com.bank.auth.controller;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.bank.auth.dto.whatsapp.WhatsappInitRequest;
import com.bank.auth.dto.whatsapp.WhatsappTokenRequest;
import com.bank.auth.service.WhatsappAuthService;

import jakarta.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/api/v1/auth/whatsapp")
public class WhatsappAuthController {

    @Autowired
    private WhatsappAuthService service;

    @PostMapping("/init")
    public Map<String,Object> init(
            @RequestBody WhatsappInitRequest req,
            @RequestHeader("User-Agent") String ua,
            HttpServletRequest request){

        return service.init(req, ua, request);
    }

    @PostMapping("/validate")
public Map<String,Object> validate(@RequestBody WhatsappTokenRequest req){
    return service.validate(req.getSessionToken(), req.getJourneyId());
}


   @PostMapping("/approve")
public Map<String,String> approve(@RequestBody WhatsappTokenRequest req){
    return service.approve(req.getSessionToken(), req.getJourneyId());
}

    @PostMapping("/deny")
public Map<String,String> deny(@RequestBody WhatsappTokenRequest req){
    return service.deny(req.getSessionToken(), req.getJourneyId());
}

   @PostMapping("/status")
public Map<String,String> status(@RequestBody WhatsappTokenRequest req){
    return service.getStatus(req.getSessionToken(), req.getJourneyId());
}
}
