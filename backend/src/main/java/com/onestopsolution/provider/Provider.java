package com.onestopsolution.provider;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "providers")
public class Provider {
    @Id
    @GeneratedValue
    private UUID id;
    @Column(name = "provider_type", nullable = false)
    private String providerType;
    @Column(name = "verification_status", nullable = false)
    private String verificationStatus;
    @Column(name = "public_profile_status", nullable = false)
    private String publicProfileStatus;
    @Column(name = "display_name", nullable = false)
    private String displayName;
    private String specialty;
    private String city;
    @Column(name = "postal_code")
    private String postalCode;
    @Column(name = "consultation_fee")
    private BigDecimal consultationFee;
    private String currency;
    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    public UUID getId() { return id; }
    public String getProviderType() { return providerType; }
    public String getVerificationStatus() { return verificationStatus; }
    public String getDisplayName() { return displayName; }
    public String getSpecialty() { return specialty; }
    public String getCity() { return city; }
    public String getPostalCode() { return postalCode; }
    public BigDecimal getConsultationFee() { return consultationFee; }
    public String getCurrency() { return currency; }
}
