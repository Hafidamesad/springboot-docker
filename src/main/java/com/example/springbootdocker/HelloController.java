package com.example.springbootdocker;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("/")
    public String home() {
        return "Bienvenue sur l'application Spring Boot Dockerisée!";
    }

    @GetMapping("/hello")
    public String hello() {
        return "Hello from Spring Boot Docker!";
    }
}