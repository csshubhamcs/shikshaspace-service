package com.shikshaspace.shikshaspace_service.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class HealthController {


    //testing
    @GetMapping("/health")
    public String health() {
        return "shikshaspace Service is running PERFECT";
    }
}
