package com.onestopsolution.provider;

import java.sql.Timestamp;
import java.util.List;
import java.util.UUID;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1")
public class ProviderController {
    private final JdbcTemplate jdbc;

    public ProviderController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public record Provider(UUID id, String providerType, String displayName, String specialty,
                           String city, String postalCode, String verificationStatus,
                           java.math.BigDecimal consultationFee, String currency) {}

    @GetMapping("/doctors")
    public List<Provider> doctors(@RequestParam(required = false) String specialty,
                                  @RequestParam(required = false) String city) {
        var sql = new StringBuilder("""
            SELECT id, provider_type, display_name, specialty, city, postal_code,
                   verification_status, consultation_fee, currency
            FROM providers WHERE provider_type='DOCTOR' AND public_profile_status='PUBLISHED'
            """);
        if (specialityPresent(specialty)) sql.append(" AND LOWER(specialty) LIKE ?");
        if (city != null && !city.isBlank()) sql.append(" AND LOWER(city) LIKE ?");
        sql.append(" ORDER BY display_name");

        if (specialityPresent(specialty) && city != null && !city.isBlank())
            return jdbc.query(sql.toString(), providerMapper(),
                "%" + specialty.toLowerCase() + "%", "%" + city.toLowerCase() + "%");
        if (specialityPresent(specialty))
            return jdbc.query(sql.toString(), providerMapper(), "%" + specialty.toLowerCase() + "%");
        if (city != null && !city.isBlank())
            return jdbc.query(sql.toString(), providerMapper(), "%" + city.toLowerCase() + "%");
        return jdbc.query(sql.toString(), providerMapper());
    }

    @GetMapping("/doctors/{id}")
    public Provider doctor(@PathVariable UUID id) {
        return jdbc.queryForObject("""
            SELECT id, provider_type, display_name, specialty, city, postal_code,
                   verification_status, consultation_fee, currency
            FROM providers WHERE id=? AND provider_type='DOCTOR'
            """, providerMapper(), id);
    }

    @GetMapping("/nurses")
    public List<Provider> nurses(@RequestParam(required = false) String postalCode) {
        var sql = """
            SELECT id, provider_type, display_name, specialty, city, postal_code,
                   verification_status, consultation_fee, currency
            FROM providers WHERE provider_type='Nurse' AND public_profile_status='PUBLISHED'
            """;
        if (postalCode != null && !postalCode.isBlank())
            return jdbc.query(sql + " AND postal_code=? ORDER BY display_name", providerMapper(), postalCode);
        return jdbc.query(sql + " ORDER BY display_name", providerMapper());
    }

    private boolean specialityPresent(String value) {
        return value != null && !value.isBlank();
    }

    private org.springframework.jdbc.core.RowMapper<Provider> providerMapper() {
        return (rs, row) -> new Provider(
            rs.getObject("id", UUID.class), rs.getString("provider_type"), rs.getString("display_name"),
            rs.getString("specialty"), rs.getString("city"), rs.getString("postal_code"),
            rs.getString("verification_status"), rs.getBigDecimal("consultation_fee"),
            rs.getString("currency"));
    }
}
