package com.ead.feedback.repository;

import com.ead.feedback.entity.Transport;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface TransportRepository extends JpaRepository<Transport, Long> {
    Optional<Transport> findByTransportTypeAndNumberAndRoute(String transportType, String number, String route);
}
