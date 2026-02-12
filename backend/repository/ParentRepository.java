package com.clubattendance.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.clubattendance.backend.entity.Parent;

public interface ParentRepository extends JpaRepository<Parent, Long> {
}
