package com.ead.feedback.service;

import com.ead.feedback.entity.Transport;
import com.ead.feedback.repository.TransportRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class TransportService {

    @Autowired
    private TransportRepository transportRepository;

    public List<Transport> getAllTransports() {
        return transportRepository.findAll();
    }

    public Transport findById(Long id) {
        return transportRepository.findById(id).orElseThrow(() -> new RuntimeException("Transport not found"));
    }
}
