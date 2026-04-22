package com.ead.feedback.repository;

import com.ead.feedback.entity.RatingSummary;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface RatingSummaryRepository extends JpaRepository<RatingSummary, Long> {
    Optional<RatingSummary> findByTransportId(Long transportId);
}
