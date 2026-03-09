package com.clubattendance.backend.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import com.clubattendance.backend.entity.Student;

public interface StudentRepository
        extends JpaRepository<Student, Long> {

    Optional<Student> findByEmailAndPassword(
            String email,
            String password);
    
    Optional<Student> findByEmailAndName(String email, String name);
    
    Optional<Student> findByEmail(String email);
    
    Optional<Student> findByRegNo(String regNo);
}