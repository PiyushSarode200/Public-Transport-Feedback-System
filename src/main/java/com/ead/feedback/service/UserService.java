package com.ead.feedback.service;

import com.ead.feedback.entity.User;
import com.ead.feedback.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import javax.annotation.PostConstruct;
import java.util.Collections;

@Service
public class UserService implements UserDetailsService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;
    
    @Autowired
    private org.springframework.jdbc.core.JdbcTemplate jdbcTemplate;

    @PostConstruct
    public void patchDatabaseSchema() {
        try {
            // Patches the travel_time column from TIME type to VARCHAR type 
            // so descriptive words like "Afternoon" don't get rejected.
            jdbcTemplate.execute("ALTER TABLE feedback MODIFY travel_time VARCHAR(255)");
            System.out.println("===> [SYSTEM] Database Schema 'travel_time' Successfully Patched to VARCHAR!");
        } catch (Exception e) {
            System.out.println("===> [SYSTEM] Database Schema 'travel_time' Already Patched or Error: " + e.getMessage());
        }

        try {
            // Removes manually added transport_type column from the feedback table which causes MySQL default constraint drops
            jdbcTemplate.execute("ALTER TABLE feedback DROP COLUMN transport_type");
            System.out.println("===> [SYSTEM] Rogue Database Schema 'transport_type' Successfully Dropped from feedback table!");
        } catch (Exception e) {
            // Fails silently if the column already doesn't exist
        }
    }

    // Removed @PostConstruct initAdmin because admin is now fully hardcoded in memory, 
    // exactly as requested by the user.

    public void registerUser(String username, String password) {
        if (userRepository.findByUsername(username).isPresent()) {
            throw new RuntimeException("User already exists!");
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(passwordEncoder.encode(password));
        user.setRole("ROLE_USER");
        userRepository.save(user);
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        
        // --- 1. HARDCODED ADMIN AUTHENTICATION ---
        if (username != null && "admin".equals(username.trim().toLowerCase())) {
            return new org.springframework.security.core.userdetails.User(
                    "admin",
                    passwordEncoder.encode("admin123"), // Hardcoded Password
                    Collections.singletonList(new SimpleGrantedAuthority("ROLE_ADMIN"))
            );
        }

        // --- 2. DATABASE PASSENGER AUTHENTICATION ---
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new UsernameNotFoundException("Invalid username or password."));

        return new org.springframework.security.core.userdetails.User(
                user.getUsername(),
                user.getPassword(),
                Collections.singletonList(new SimpleGrantedAuthority(user.getRole()))
        );
    }
}
