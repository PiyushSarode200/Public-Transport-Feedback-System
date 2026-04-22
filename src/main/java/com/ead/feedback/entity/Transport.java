package com.ead.feedback.entity;

import javax.persistence.*;

@Entity
@Table(name = "transport", uniqueConstraints = {
    @UniqueConstraint(columnNames = {"transport_type", "number", "route"})
})
public class Transport {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "transport_type", nullable = false)
    private String transportType; // Bus, Metro, Train

    @Column(nullable = false)
    private String number;

    @Column(nullable = false)
    private String route;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTransportType() { return transportType; }
    public void setTransportType(String transportType) { this.transportType = transportType; }

    public String getNumber() { return number; }
    public void setNumber(String number) { this.number = number; }

    public String getRoute() { return route; }
    public void setRoute(String route) { this.route = route; }
}
