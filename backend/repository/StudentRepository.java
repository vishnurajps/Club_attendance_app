package com.clubattendance.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.clubattendance.backend.entity.Student;

public interface StudentRepository extends JpaRepository<Student, Long> {
}
