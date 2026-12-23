package com.onestopsolution.international;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import java.sql.Timestamp;
import java.time.Instant;
import java.util.UUID;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/international-enquiries")
public class InternationalController {
    private final JdbcTemplate jdbc;

    public InternationalController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public record Enquiry(@NotBlank String name, @Email @NotBlank String email,
                          @NotBlank String country, @NotBlank String treatmentInterest,
                          boolean consent) {}

    @PostMapping
    public java.util.Map<String, Object> create(@jakarta.validation.Valid @RequestBody Enquiry enquiry) {
        if (!enquiry.consent()) throw new IllegalArgumentException("Consent is required");
        var id = UUID.randomUUID();
        jdbc.update("""
            INSERT INTO international_enquiries
              (id,name,email,country,treatment_interest,consent,status,created_at)
            VALUES (?,?,?,?,?,?,?,?)
            """, id, enquiry.name(), enquiry.email(), enquiry.country(),
            enquiry.treatmentInterest(), true, "NEW", Timestamp.from(Instant.now()));
        return java.util.Map.of("enquiryId", id, "status", "NEW",
            "message", "Our international patient coordinator will contact you");
    }
}
