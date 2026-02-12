package com.clubattendance.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.clubattendance.backend.entity.Faculty;

public interface FacultyRepository extends JpaRepository<Faculty, Long> {
}
