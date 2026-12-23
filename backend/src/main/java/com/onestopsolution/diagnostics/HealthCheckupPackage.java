package com.onestopsolution.diagnostics;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "health_checkup_packages")
public class HealthCheckupPackage {
    @Id
    private UUID id;
    private String slug;
    private String name;
    @Column(name = "parameters_count")
    private int parametersCount;
    @Column(name = "includes_radiology")
    private boolean includesRadiology;
    @Column(name = "includes_laboratory")
    private boolean includesLaboratory;
    @Column(name = "list_price")
    private BigDecimal listPrice;
    @Column(name = "offer_price")
    private BigDecimal offerPrice;
    private String currency;
    private boolean active;

    protected HealthCheckupPackage() {}

    public UUID getId() { return id; }
    public String getSlug() { return slug; }
    public String getName() { return name; }
    public int getParametersCount() { return parametersCount; }
    public boolean isIncludesRadiology() { return includesRadiology; }
    public boolean isIncludesLaboratory() { return includesLaboratory; }
    public BigDecimal getListPrice() { return listPrice; }
    public BigDecimal getOfferPrice() { return offerPrice; }
    public String getCurrency() { return currency; }
}
