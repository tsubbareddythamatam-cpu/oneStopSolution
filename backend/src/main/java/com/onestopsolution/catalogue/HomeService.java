package com.onestopsolution.catalogue;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "home_services")
public class HomeService {
    @Id
    @GeneratedValue
    private UUID id;
    private String category;
    private String name;
    private String description;
    private boolean active;
    private BigDecimal amount;
    private String currency;

    public UUID getId() { return id; }
    public String getCategory() { return category; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public boolean isActive() { return active; }
    public BigDecimal getAmount() { return amount; }
    public String getCurrency() { return currency; }
}
