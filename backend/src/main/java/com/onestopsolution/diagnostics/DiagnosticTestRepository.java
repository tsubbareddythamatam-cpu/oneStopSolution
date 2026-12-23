package com.onestopsolution.diagnostics;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DiagnosticTestRepository extends JpaRepository<DiagnosticTest, UUID> {
    List<DiagnosticTest> findByActiveTrueOrderByNameAsc();
    List<DiagnosticTest> findByActiveTrueAndNameContainingIgnoreCaseOrderByNameAsc(String name);
    Optional<DiagnosticTest> findBySlugAndActiveTrue(String slug);
}
