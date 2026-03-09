package com.clubattendance.backend.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import com.clubattendance.backend.entity.Faculty;

public interface FacultyRepository
        extends JpaRepository<Faculty, Long> {

    Optional<Faculty> findByEmailAndPassword(
            String email,
            String password);
    
    Optional<Faculty> findByEmailAndName(String email, String name);
    
    Optional<Faculty> findByEmail(String email);
}