package com.clubattendance.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@EnableJpaRepositories(basePackages = "com.clubattendance.backend.repository")
@EntityScan(basePackages = "com.clubattendance.backend.entity")
public class ClubAttendanceBackendApplication {

    public static void main(String[] args) {
        SpringApplication.run(ClubAttendanceBackendApplication.class, args);
    }
}
