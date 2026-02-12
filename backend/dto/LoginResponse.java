package com.clubattendance.backend.dto;

public class LoginResponse {

    private String status;
    private String role;
    private String name;
    private String club;

    public LoginResponse() {
    }

    public LoginResponse(String status, String role, String name, String club) {
        this.status = status;
        this.role = role;
        this.name = name;
        this.club = club;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getClub() {
        return club;
    }

    public void setClub(String club) {
        this.club = club;
    }
}
