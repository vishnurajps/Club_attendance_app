package com.clubattendance.backend.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.clubattendance.backend.entity.Participation;

@Repository
public interface ParticipationRepository
        extends JpaRepository<Participation, Long> {

    // ================= DUPLICATE CHECK =================

    boolean existsByStudentRegNoAndActivityId(
            String studentRegNo,
            Long activityId);

    // ================= STUDENT SIDE =================

    List<Participation> findByStudentRegNo(String regNo);

    List<Participation> findByStudentRegNoAndStatus(
            String studentRegNo,
            String status);

    // ================= FACULTY SIDE =================

    List<Participation> findByFacultyNameAndStatus(
            String facultyName,
            String status);

    List<Participation> findByFacultyName(
            String facultyName);

    // ================= PARENT SIDE =================

    List<Participation> findByStatus(
            String status);

    List<Participation> findByClubNameAndStatus(
            String clubName,
            String status);
    
    

    // ================= GENERAL =================

    List<Participation> findByActivityId(
            Long activityId);

    List<Participation> findByClubName(
            String clubName);
}