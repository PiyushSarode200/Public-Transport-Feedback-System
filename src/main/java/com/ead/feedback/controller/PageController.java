package com.ead.feedback.controller;

import com.ead.feedback.entity.Feedback;
import com.ead.feedback.entity.Transport;
import com.ead.feedback.entity.User;
import com.ead.feedback.repository.FeedbackRepository;
import com.ead.feedback.repository.TransportRepository;
import com.ead.feedback.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.security.Principal;

@Controller
public class PageController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private FeedbackRepository feedbackRepository;
    
    @Autowired
    private TransportRepository transportRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    // Home Page
    @GetMapping("/")
    public String home() {
        return "home";
    }

    //------------------------------------
    // USER FLOW
    //------------------------------------
    @GetMapping("/user/login")
    public String userLogin() {
        return "user-login";
    }

    @GetMapping("/user/signup")
    public String userSignup() {
        return "signup";
    }

    @PostMapping("/user/signup")
    public String processUserSignup(@RequestParam("username") String username, 
                                    @RequestParam("password") String password, 
                                    Model model) {
        try {
            if(userRepository.findByUsername(username).isPresent()){
                throw new RuntimeException("Username already exists!");
            }
            User user = new User();
            user.setUsername(username);
            user.setPassword(passwordEncoder.encode(password));
            user.setRole("ROLE_USER");
            userRepository.save(user);

            model.addAttribute("successMsg", "Registration successful! Please login.");
            return "user-login";
        } catch (Exception e) {
            model.addAttribute("errorMsg", e.getMessage());
            return "signup";
        }
    }

    @GetMapping("/feedback")
    public String feedbackForm(Model model) {
        return "feedback-form";
    }

    @PostMapping("/feedback")
    public String submitFeedback(@RequestParam("transportNumber") String transportNumberRaw,
                                 @RequestParam("transportType") String transportType,
                                 @RequestParam("cleanliness") int cleanliness,
                                 @RequestParam("punctuality") int punctuality,
                                 @RequestParam("issueType") String issueType,
                                 @RequestParam("travelTime") String travelTime,
                                 @RequestParam("location") String location,
                                 @RequestParam("comment") String comment,
                                 Principal principal,
                                 Model model) {
        
        try {
            // 1. Format the Transport Number
            String prefix = "";
            if ("Bus".equalsIgnoreCase(transportType)) prefix = "B-";
            else if ("Metro".equalsIgnoreCase(transportType)) prefix = "M-";
            else if ("Train".equalsIgnoreCase(transportType)) prefix = "T-";
            
            String formattedNumber = prefix + transportNumberRaw.replaceAll("[^0-9]", "");
            String defaultRoute = "General"; // Used for composite unique constraint
            
            // 2. Intelligently fetch or create Unified Transport metadata
            Transport transport = transportRepository.findByTransportTypeAndNumberAndRoute(transportType, formattedNumber, defaultRoute)
                    .orElseGet(() -> {
                         Transport newT = new Transport();
                         newT.setTransportType(transportType);
                         newT.setNumber(formattedNumber);
                         newT.setRoute(defaultRoute);
                         return transportRepository.save(newT);
                    });

            User user = null;
            if(principal != null) {
                user = userRepository.findByUsername(principal.getName()).orElse(null);
            }

            Feedback f = new Feedback();
            f.setTransport(transport);
            f.setUser(user);
            f.setCleanliness(cleanliness);
            f.setPunctuality(punctuality);
            f.setIssueType(issueType);
            f.setTravelTime(travelTime);
            f.setLocation(location);
            f.setComment(comment);
            f.setStatus("PENDING");
            
            feedbackRepository.save(f);

            model.addAttribute("successMsg", "Thank you! Your feedback has been recorded into the database safely.");
        } catch (Exception e) {
            e.printStackTrace();
            // Dig down to root cause safely for SQL constraint tracing
            Throwable root = e;
            while (root.getCause() != null && root != root.getCause()) {
                root = root.getCause();
            }
            model.addAttribute("errorMsg", "DATABASE REJECTION CAUSE: " + root.getMessage());
        }
        
        return "feedback-form";
    }

    //------------------------------------
    // ADMIN FLOW
    //------------------------------------
    @GetMapping("/admin/login")
    public String adminLogin() {
        return "admin-login";
    }

    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {
        java.util.List<Feedback> all = feedbackRepository.findAll();
        long totalFeedback = all.size();
        long completed = all.stream().filter(f -> "COMPLETED".equals(f.getStatus())).count();
        long notCompleted = all.stream().filter(f -> "NOT_COMPLETED".equals(f.getStatus()) || "PENDING".equals(f.getStatus())).count();
        double avgRating = all.stream()
                .mapToDouble(f -> (f.getCleanliness() + f.getPunctuality()) / 2.0)
                .average().orElse(0.0);

        model.addAttribute("totalFeedback", totalFeedback);
        model.addAttribute("completed", completed);
        model.addAttribute("notCompleted", notCompleted);
        model.addAttribute("avgRating", String.format("%.1f", avgRating));
        
        model.addAttribute("feedbackList", feedbackRepository.findTop50ByOrderBySubmittedAtDesc());
        return "dashboard";
    }

    @PostMapping("/admin/feedback/status")
    public String updateFeedbackStatus(@RequestParam("feedbackId") Long feedbackId,
                                       @RequestParam("status") String status) {
        Feedback f = feedbackRepository.findById(feedbackId).orElse(null);
        if (f != null) {
            f.setStatus(status);
            feedbackRepository.save(f);
        }
        return "redirect:/admin/dashboard"; // Forces page reload instantly pulling fresh DB data
    }
}
