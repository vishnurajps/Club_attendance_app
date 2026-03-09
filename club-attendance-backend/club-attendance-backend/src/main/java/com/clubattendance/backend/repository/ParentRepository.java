package com.clubattendance.backend.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.clubattendance.backend.entity.Parent;

@Repository
public interface ParentRepository extends JpaRepository<Parent, Long> {

    Optional<Parent> findByEmailAndPassword(String email, String password);

    Optional<Parent> findByEmailAndName(String email, String name);
    
    Optional<Parent> findByEmail(String email);
}
