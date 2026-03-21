package com.bank.auth.controller;

import com.bank.auth.dto.QrRequest;
import com.bank.auth.dto.QrValidateRequest;
import com.bank.auth.dto.QrApproveRequest;
import com.bank.auth.service.QrService;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/auth/qr")
public class QrController {

    @Autowired
    private QrService qrService;

    @PostMapping("/generate")
    public Map<String,Object> generateQr(
            @RequestBody QrRequest req,
            @RequestHeader("User-Agent") String ua,
            HttpServletRequest request
    ) throws Exception {

        return qrService.generate(req, ua, request);
    }

    @PostMapping("/validate")
    public Map<String,Object> validate(@RequestBody QrValidateRequest req){
        return qrService.validate(req);
    }

    @PostMapping("/approve")
    public Map<String,String> approve(@RequestBody QrApproveRequest req){
        return qrService.approve(req);
    }
}