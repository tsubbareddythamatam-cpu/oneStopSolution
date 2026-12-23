package com.onestopsolution.diagnostics;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/health-checkup-packages")
public class HealthCheckupPackageController {
    private final HealthCheckupPackageRepository repository;

    public HealthCheckupPackageController(HealthCheckupPackageRepository repository) {
        this.repository = repository;
    }

    public record PackageDetails(UUID id, String slug, String name, int parametersCount,
                                 boolean includesRadiology, boolean includesLaboratory,
                                 BigDecimal listPrice, BigDecimal offerPrice, String currency) {
        static PackageDetails from(HealthCheckupPackage item) {
            return new PackageDetails(item.getId(), item.getSlug(), item.getName(),
                item.getParametersCount(), item.isIncludesRadiology(), item.isIncludesLaboratory(),
                item.getListPrice(), item.getOfferPrice(), item.getCurrency());
        }
    }

    @GetMapping
    @Transactional(readOnly = true)
    public List<PackageDetails> list(@RequestParam(required = false) String query) {
        var packages = query == null || query.isBlank()
            ? repository.findByActiveTrueOrderByNameAsc()
            : repository.findByActiveTrueAndNameContainingIgnoreCaseOrderByNameAsc(query.trim());
        return packages.stream().map(PackageDetails::from).toList();
    }
}
