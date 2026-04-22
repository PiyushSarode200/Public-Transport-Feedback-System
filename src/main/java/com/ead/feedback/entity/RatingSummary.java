package com.ead.feedback.entity;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "rating_summary")
public class RatingSummary {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "transport_id", nullable = false)
    private Transport transport;

    @Column(name = "avg_cleanliness")
    private double avgCleanliness;

    @Column(name = "avg_punctuality")
    private double avgPunctuality;

    @Column(name = "total_feedback")
    private int totalFeedback;

    @Column(name = "last_updated")
    private LocalDateTime lastUpdated;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Transport getTransport() { return transport; }
    public void setTransport(Transport transport) { this.transport = transport; }

    public double getAvgCleanliness() { return avgCleanliness; }
    public void setAvgCleanliness(double avgCleanliness) { this.avgCleanliness = avgCleanliness; }

    public double getAvgPunctuality() { return avgPunctuality; }
    public void setAvgPunctuality(double avgPunctuality) { this.avgPunctuality = avgPunctuality; }

    public int getTotalFeedback() { return totalFeedback; }
    public void setTotalFeedback(int totalFeedback) { this.totalFeedback = totalFeedback; }

    public LocalDateTime getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(LocalDateTime lastUpdated) { this.lastUpdated = lastUpdated; }
}
