package com.hospital.webui.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.reactive.function.client.WebClient;

@Controller
@RequestMapping("/web-ui")
public class WebController {

    @Autowired
    private WebClient.Builder webClientBuilder;

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("title", "Hospital Management System");
        return "index";
    }

    @GetMapping("/doctors")
    public String doctors(Model model) {
        model.addAttribute("title", "Doctor Management");
        return "doctors";
    }

    @GetMapping("/patients")
    public String patients(Model model) {
        model.addAttribute("title", "Patient Management");
        return "patients";
    }

    @GetMapping("/appointments")
    public String appointments(Model model) {
        model.addAttribute("title", "Appointment Management");
        return "appointments";
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("title", "Dashboard");
        return "dashboard";
    }

    @GetMapping("/login")
    public String login(Model model) {
        model.addAttribute("title", "Login");
        return "login";
    }

    @GetMapping("/signup")
    public String signup(Model model) {
        model.addAttribute("title", "Sign Up");
        return "signup";
    }
}
