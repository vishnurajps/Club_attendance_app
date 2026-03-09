package com.clubattendance.backend.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.clubattendance.backend.entity.Activity;

public interface ActivityRepository
        extends JpaRepository<Activity, Long> {

    List<Activity> findByFacultyName(String facultyName);
}