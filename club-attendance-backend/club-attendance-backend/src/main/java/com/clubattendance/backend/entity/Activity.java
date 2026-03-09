package com.clubattendance.backend.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "activities")
public class Activity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "activity_name")
    private String activityName;

    @Column(name = "club_name")
    private String clubName;

    @Column(name = "start_date")
    private String startDate;

    @Column(name = "end_date")
    private String endDate;

    @Column(name = "faculty_name")
    private String facultyName;

    private String place;

    // Getters and Setters

    public Long getId() { return id; }

    public String getActivityName() { return activityName; }
    public void setActivityName(String activityName) {
        this.activityName = activityName;
    }

    public String getClubName() { return clubName; }
    public void setClubName(String clubName) {
        this.clubName = clubName;
    }

    public String getStartDate() { return startDate; }
    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getEndDate() { return endDate; }
    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }

    public String getFacultyName() { return facultyName; }
    public void setFacultyName(String facultyName) {
        this.facultyName = facultyName;
    }

    public String getPlace() { return place; }
    public void setPlace(String place) {
        this.place = place;
    }
}