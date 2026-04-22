package com.ead.feedback.service;

import com.ead.feedback.entity.Feedback;
import com.ead.feedback.entity.RatingSummary;
import com.ead.feedback.entity.Transport;
import com.ead.feedback.repository.FeedbackRepository;
import com.ead.feedback.repository.RatingSummaryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class FeedbackService {

    @Autowired
    private FeedbackRepository feedbackRepository;

    @Autowired
    private TransportService transportService;

    @Autowired
    private DataSource dataSource;

    @Autowired
    private SimpMessagingTemplate messagingTemplate;

    @Transactional
    public Feedback saveFeedback(Long transportId, Feedback feedback) {
        Transport transport = transportService.findById(transportId);
        feedback.setTransport(transport);
        feedback.setSubmittedAt(LocalDateTime.now());
        feedback.setStatus("PENDING");
        
        Feedback saved = feedbackRepository.save(feedback);
        
        // Update rating summary via JDBC
        updateRatingSummaryJDBC(transportId);

        // Send real-time update to dashboard
        messagingTemplate.convertAndSend("/topic/feedbacks", saved);

        return saved;
    }

    public List<Feedback> getRecentFeedbacks() {
        return feedbackRepository.findTop50ByOrderBySubmittedAtDesc();
    }

    // STEP 10: JDBC Implementation for updating rating_summary
    public void updateRatingSummaryJDBC(Long transportId) {
        String calculateSql = "SELECT AVG(cleanliness) as avg_c, AVG(punctuality) as avg_p, COUNT(id) as total FROM feedback WHERE transport_id = ?";
        String checkSummarySql = "SELECT id FROM rating_summary WHERE transport_id = ?";
        String updateSql = "UPDATE rating_summary SET avg_cleanliness = ?, avg_punctuality = ?, total_feedback = ?, last_updated = ? WHERE transport_id = ?";
        String insertSql = "INSERT INTO rating_summary (transport_id, avg_cleanliness, avg_punctuality, total_feedback, last_updated) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = dataSource.getConnection()) {
            
            // 1. Calculate averages
            double avgClean = 0;
            double avgPunct = 0;
            int total = 0;
            
            try (PreparedStatement calcStmt = conn.prepareStatement(calculateSql)) {
                calcStmt.setLong(1, transportId);
                try (ResultSet rs = calcStmt.executeQuery()) {
                    if (rs.next()) {
                        avgClean = rs.getDouble("avg_c");
                        avgPunct = rs.getDouble("avg_p");
                        total = rs.getInt("total");
                    }
                }
            }

            // 2. Check if summary exists
            boolean exists = false;
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSummarySql)) {
                checkStmt.setLong(1, transportId);
                try (ResultSet rs = checkStmt.executeQuery()) {
                    exists = rs.next();
                }
            }

            // 3. Insert or Update
            if (exists) {
                try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                    updateStmt.setDouble(1, avgClean);
                    updateStmt.setDouble(2, avgPunct);
                    updateStmt.setInt(3, total);
                    updateStmt.setObject(4, LocalDateTime.now());
                    updateStmt.setLong(5, transportId);
                    updateStmt.executeUpdate();
                }
            } else {
                try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                    insertStmt.setLong(1, transportId);
                    insertStmt.setDouble(2, avgClean);
                    insertStmt.setDouble(3, avgPunct);
                    insertStmt.setInt(4, total);
                    insertStmt.setObject(5, LocalDateTime.now());
                    insertStmt.executeUpdate();
                }
            }
            
            // Send dashboard update for summary
            messagingTemplate.convertAndSend("/topic/summary", "updated_" + transportId);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
