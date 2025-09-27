package com.shikshaspace.shikshaspace_service.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class Testing {

    @GetMapping("/shikshaspace/test")
    public String test() {
        return "test for shikshaspace service";
    }
}
