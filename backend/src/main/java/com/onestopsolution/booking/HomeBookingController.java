package com.onestopsolution.booking;

import jakarta.validation.constraints.Future;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;
import java.util.UUID;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.http.HttpStatus;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/v1/home-bookings")
public class HomeBookingController {
    private final JdbcTemplate jdbc;

    public HomeBookingController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public record BookingRequest(@NotNull UUID serviceId, UUID addressId, @NotNull @Future Instant startAt,
                                 @NotNull int durationHours, @Size(max = 2000) String careRequirements) {}
    public record BookingResponse(UUID bookingId, String status, String currency,
                                  BigDecimal estimatedAmount, String message) {}
    public record Booking(UUID id, UUID serviceId, String status, Instant startAt,
                          Instant endAt, BigDecimal amount, String currency) {}

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Transactional
    public BookingResponse create(@jakarta.validation.Valid @RequestBody BookingRequest request) {
        var endAt = request.startAt().plus(java.time.Duration.ofHours(request.durationHours()));
        var service = jdbc.queryForMap("SELECT amount, currency FROM home_services WHERE id=? AND active=TRUE", request.serviceId());
        var amount = (BigDecimal) service.get("amount");
        var currency = (String) service.get("currency");
        var bookingId = UUID.randomUUID();

        jdbc.update("""
            INSERT INTO home_service_bookings
              (id,patient_id,service_id,address_id,start_at,end_at,status,amount,currency,care_requirements,created_at)
            VALUES (?,?,?,?,?,?,?,?,?,?,?)
            """, bookingId, null, request.serviceId(), request.addressId(),
            java.sql.Timestamp.from(request.startAt()), java.sql.Timestamp.from(endAt),
            "REQUESTED", amount, currency, request.careRequirements(),
            java.sql.Timestamp.from(Instant.now()));

        return new BookingResponse(bookingId, "REQUESTED", currency, amount,
            "Booking request received");
    }

    @GetMapping("/{id}")
    public Booking get(@PathVariable UUID id) {
        return jdbc.queryForObject("""
            SELECT id, service_id, status, start_at, end_at, amount, currency
            FROM home_service_bookings WHERE id=?
            """, (rs, row) -> new Booking(rs.getObject("id", UUID.class),
            rs.getObject("service_id", UUID.class), rs.getString("status"),
            rs.getTimestamp("start_at").toInstant(), rs.getTimestamp("end_at").toInstant(),
            rs.getBigDecimal("amount"), rs.getString("currency")), id);
    }

    @PostMapping("/{id}/cancel")
    public BookingResponse cancel(@PathVariable UUID id) {
        var updated = jdbc.update("""
            UPDATE home_service_bookings SET status='CANCELLED'
            WHERE id=? AND status NOT IN ('CANCELLED','COMPLETED')
            """, id);
        if (updated == 0) throw new ResponseStatusException(HttpStatus.CONFLICT, "Booking cannot be cancelled");
        var row = jdbc.queryForMap("SELECT status, amount, currency FROM home_service_bookings WHERE id=?", id);
        return new BookingResponse(id, (String) row.get("status"), (String) row.get("currency"),
            (BigDecimal) row.get("amount"), "Booking cancelled");
    }
}
