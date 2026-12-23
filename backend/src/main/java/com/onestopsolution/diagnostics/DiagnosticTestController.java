package com.onestopsolution.diagnostics;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import org.springframework.http.HttpStatus;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/v1/diagnostic-tests")
public class DiagnosticTestController {
    private final DiagnosticTestRepository repository;

    public DiagnosticTestController(DiagnosticTestRepository repository) {
        this.repository = repository;
    }

    public record TestDetails(UUID id, String slug, String name, String category,
                              String providerName, String city, String preparation,
                              BigDecimal amount, String currency, String collectionModes,
                              String sourceUrl, List<String> categories) {
        static TestDetails from(DiagnosticTest test) {
            return new TestDetails(test.getId(), test.getSlug(), test.getName(), test.getCategory(),
                test.getProviderName(), test.getCity(), test.getPreparation(), test.getAmount(),
                test.getCurrency(), test.getCollectionModes(), test.getSourceUrl(),
                List.copyOf(test.getCategories()));
        }
    }

    @GetMapping
    @Transactional(readOnly = true)
    public List<TestDetails> list(@RequestParam(required = false) String query) {
        var tests = query == null || query.isBlank()
            ? repository.findByActiveTrueOrderByNameAsc()
            : repository.findByActiveTrueAndNameContainingIgnoreCaseOrderByNameAsc(query.trim());
        return tests.stream().map(TestDetails::from).toList();
    }

    @GetMapping("/{slug}")
    @Transactional(readOnly = true)
    public TestDetails details(@PathVariable String slug) {
        return repository.findBySlugAndActiveTrue(slug)
            .map(TestDetails::from)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Test not found"));
    }
}
