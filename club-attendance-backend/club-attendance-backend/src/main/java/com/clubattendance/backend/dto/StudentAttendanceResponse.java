package com.clubattendance.backend.dto;

import java.util.List;
import com.clubattendance.backend.entity.Participation;

public class StudentAttendanceResponse {

    private String name;
    private String regNo;
    private String email;
    private int eventCount;
    private List<Participation> events;

    public StudentAttendanceResponse(
            String name,
            String regNo,
            String email,
            int eventCount,
            List<Participation> events) {

        this.name = name;
        this.regNo = regNo;
        this.email = email;
        this.eventCount = eventCount;
        this.events = events;
    }

    public String getName() { return name; }
    public String getRegNo() { return regNo; }
    public String getEmail() { return email; }
    public int getEventCount() { return eventCount; }
    public List<Participation> getEvents() { return events; }
}