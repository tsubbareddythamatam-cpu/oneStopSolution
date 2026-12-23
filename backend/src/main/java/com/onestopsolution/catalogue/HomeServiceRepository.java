package com.onestopsolution.catalogue;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface HomeServiceRepository extends JpaRepository<HomeService, UUID> {
    List<HomeService> findByActiveTrueOrderByCategoryAscNameAsc();
}
