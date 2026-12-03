package com.florashop.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {
	 
    private final String ADMIN_USERNAME = "admin";
    private final String ADMIN_PASSWORD = "admin123";



    
    @GetMapping("/")
    public String homePage() {
        return "home";
    }


   
    @PostMapping("/admin/login")
    public String loginAdmin(
            @RequestParam("adminUsername") String adminUsername,
            @RequestParam("adminPassword") String adminPassword,
            HttpSession session,
            Model model) {

        if (ADMIN_USERNAME.equals(adminUsername)
                && ADMIN_PASSWORD.equals(adminPassword)) {

            session.setAttribute("loggedInAdmin", adminUsername);

            return "redirect:/admin/dashboard";
        }

        model.addAttribute("error", "Invalid username or password");

        return "home";
    }


   
    @GetMapping("/admin/dashboard")
    public String dashboard(HttpSession session) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/";
        }

        return "dashboard";
    }
}