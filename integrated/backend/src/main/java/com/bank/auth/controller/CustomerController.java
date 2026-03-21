package com.bank.auth.controller;

import com.bank.auth.service.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;


@RestController
@RequestMapping("/api/v1/user")
public class CustomerController {


    @Autowired
    private CustomerService customerService;

    @PostMapping("/details/fetch")
    public Map<String, Object> fetch(
            @RequestHeader(value = "Authorization", required = false) String authHeader) {

        return customerService.fetchUser(authHeader);
    }


    @PostMapping("/identify")
public Map<String,Object> identify(@RequestBody Map<String,String> body){
    return customerService.identify(body);
}

@GetMapping("/test")
public String test(){
    return "WORKING";
}
}
