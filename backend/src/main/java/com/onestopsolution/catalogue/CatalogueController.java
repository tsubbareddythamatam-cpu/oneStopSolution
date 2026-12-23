package com.onestopsolution.catalogue;

import java.util.UUID;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1")
public class CatalogueController {
    private final JdbcTemplate jdbc;
    private final HomeServiceRepository repository;

    public CatalogueController(JdbcTemplate jdbc, HomeServiceRepository repository) {
        this.jdbc = jdbc;
        this.repository = repository;
    }

    public record HomeService(UUID id, String category, String name, String description,
                              boolean active, java.math.BigDecimal amount, String currency) {}

    @GetMapping("/home-services")
    public java.util.List<HomeService> services() {
        return repository.findByActiveTrueOrderByCategoryAscNameAsc().stream()
            .map(service -> new HomeService(service.getId(), service.getCategory(),
                service.getName(), service.getDescription(), service.isActive(),
                service.getAmount(), service.getCurrency()))
            .toList();
    }
}
