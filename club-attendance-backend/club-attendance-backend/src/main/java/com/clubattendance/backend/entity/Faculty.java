package com.clubattendance.backend.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "faculty")
public class Faculty {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    @Column(name = "faculty_code")
    private String facultyCode;

    @Column(name = "club_name", nullable = false)
    private String clubName;

    @Column(unique = true)
    private String email;

    private String password;

    // Getters and Setters

    public Long getId() { return id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getFacultyCode() { return facultyCode; }
    public void setFacultyCode(String facultyCode) {
        this.facultyCode = facultyCode;
    }

    public String getClubName() { return clubName; }
    public void setClubName(String clubName) {
        this.clubName = clubName;
    }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) {
        this.password = password;
    }
}