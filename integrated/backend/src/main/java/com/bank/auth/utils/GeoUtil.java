package com.bank.auth.utils;

import org.springframework.web.client.RestTemplate;

import java.util.Map;

public class GeoUtil {

    public static String getLocationFromIp(String ip) {

        System.out.println("GeoUtil called with IP: " + ip);

        if(ip.equals("127.0.0.1") || ip.equals("0:0:0:0:0:0:0:1")) {
            return "Localhost";
        }

        try {

            RestTemplate restTemplate = new RestTemplate();

            String url = "http://ip-api.com/json/" + ip;

            Map<String,Object> response =
                    restTemplate.getForObject(url, Map.class);

            System.out.println("Geo API response: " + response);

            if(response == null){
                return "Unknown";
            }

            String city = (String) response.get("city");
            String country = (String) response.get("country");

            if(city == null || country == null){
                return "Unknown";
            }

            return city + ", " + country;

        } catch (Exception e) {

            e.printStackTrace();
            return "Unknown";
        }
    }
}