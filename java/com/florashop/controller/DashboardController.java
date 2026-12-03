/*
 * package com.florashop.controller;
 * 
 * import org.springframework.stereotype.Controller; import
 * org.springframework.web.bind.annotation.GetMapping; import
 * org.springframework.web.servlet.ModelAndView;
 * 
 * import jakarta.servlet.http.HttpSession;
 * 
 * @Controller public class DashboardController {
 * 
 * @GetMapping("/dashboard") public ModelAndView openDashboard(HttpSession
 * session) {
 * 
 * 
 * if (session.getAttribute("loggedInCustomer") == null) { return new
 * ModelAndView("redirect:/login"); }
 * 
 * ModelAndView mav = new ModelAndView("dashboard");
 * 
 * return mav; }
 * 
 * }
 */