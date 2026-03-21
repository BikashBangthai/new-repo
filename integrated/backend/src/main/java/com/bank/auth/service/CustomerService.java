package com.bank.auth.service;

import com.bank.auth.entity.Customer;
import com.bank.auth.repository.CustomerRepository;
import com.bank.auth.utils.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
public class CustomerService {

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private JwtUtil jwtUtil;

    public Map<String,Object> fetchUser(String authHeader){

        if(authHeader == null || !authHeader.startsWith("Bearer ")){
            return Map.of("status","INVALID_TOKEN");
        }

        try{

            String token = authHeader.replace("Bearer ","");

            Long customerId = jwtUtil.extractCustomerId(token);

            Optional<Customer> optional = customerRepository.findById(customerId);

            if(optional.isEmpty()){
                return Map.of("status","USER_NOT_FOUND");
            }

            Customer c = optional.get();

            Map<String,Object> res = new HashMap<>();

            res.put("status","SUCCESS");
            res.put("customerId",c.getCustomerId());
            res.put("name",c.getName());
            res.put("phoneNumber",c.getPhoneNumber());
            res.put("dob",c.getDob());
            res.put("pan",c.getPan());
            res.put("whatsappBanking",
                    c.isWhatsappEnabled() ? "ENABLED" : "NOT_REGISTERED");

            return res;

        }catch(Exception e){
            return Map.of("status","INVALID_TOKEN");
        }
    }


    public Map<String,Object> identify(Map<String,String> body){

    String phone = body.get("phoneNumber");
    String pan   = body.get("pan");
    String dob   = body.get("dob");

    List<Customer> list = customerRepository.findAll();

    for(Customer c : list){

        if(phone != null && phone.equals(c.getPhoneNumber())){

            boolean panMatch = (pan == null) || pan.equalsIgnoreCase(c.getPan());
            boolean dobMatch = (dob == null) || dob.equals(c.getDob());

            if(panMatch && dobMatch){

                // 🔥 generate identifyToken
                String token = jwtUtil.generateIdentifyToken(
                        c.getCustomerId()

                );

                return Map.of(
                        "status","SUCCESS",
                        "customerId",c.getCustomerId(),
                        "name", c.getName(),
                        "phoneNumber", c.getPhoneNumber(),
                        "whatsappBanking", c.isWhatsappEnabled() ? "ENABLED" : "NOT_REGISTERED",
                        "identifyToken", token
                );
            }
        }
    }

    return Map.of("status","USER_NOT_FOUND");
}
}
