package com.onestopsolution.diagnostics;

import jakarta.persistence.Column;
import jakarta.persistence.CollectionTable;
import jakarta.persistence.ElementCollection;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Entity
@Table(name = "diagnostic_tests")
public class DiagnosticTest {
    @Id
    private UUID id;
    private String slug;
    private String name;
    private String category;
    @Column(name = "provider_name")
    private String providerName;
    private String city;
    private String preparation;
    private BigDecimal amount;
    private String currency;
    @Column(name = "collection_modes")
    private String collectionModes;
    @Column(name = "source_url")
    private String sourceUrl;
    private boolean active;
    @ElementCollection
    @CollectionTable(name = "diagnostic_test_categories", joinColumns = @JoinColumn(name = "test_id"))
    @Column(name = "category")
    private List<String> categories;

    protected DiagnosticTest() {}

    public UUID getId() { return id; }
    public String getSlug() { return slug; }
    public String getName() { return name; }
    public String getCategory() { return category; }
    public String getProviderName() { return providerName; }
    public String getCity() { return city; }
    public String getPreparation() { return preparation; }
    public BigDecimal getAmount() { return amount; }
    public String getCurrency() { return currency; }
    public String getCollectionModes() { return collectionModes; }
    public String getSourceUrl() { return sourceUrl; }
    public List<String> getCategories() { return categories; }
}
