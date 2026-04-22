package com.ead.feedback.repository;

import com.ead.feedback.entity.Feedback;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FeedbackRepository extends JpaRepository<Feedback, Long> {
    
    @EntityGraph(attributePaths = {"transport"})
    List<Feedback> findTop50ByOrderBySubmittedAtDesc();
}
