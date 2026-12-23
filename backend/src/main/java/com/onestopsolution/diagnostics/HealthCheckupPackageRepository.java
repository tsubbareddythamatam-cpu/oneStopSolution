package com.onestopsolution.diagnostics;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface HealthCheckupPackageRepository extends JpaRepository<HealthCheckupPackage, UUID> {
    List<HealthCheckupPackage> findByActiveTrueOrderByNameAsc();
    List<HealthCheckupPackage> findByActiveTrueAndNameContainingIgnoreCaseOrderByNameAsc(String name);
}
