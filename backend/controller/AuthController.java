package com.clubattendance.backend.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.clubattendance.backend.entity.Student;
import com.clubattendance.backend.entity.Faculty;
import com.clubattendance.backend.entity.Parent;
import com.clubattendance.backend.repository.StudentRepository;
import com.clubattendance.backend.repository.FacultyRepository;
import com.clubattendance.backend.repository.ParentRepository;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private FacultyRepository facultyRepository;

    @Autowired
    private ParentRepository parentRepository;

    // ===== STUDENT =====
    @PostMapping("/student/register")
    public Student registerStudent(@RequestBody Student student) {
        return studentRepository.save(student);
    }

    // ===== FACULTY =====
    @PostMapping("/faculty/register")
    public Faculty registerFaculty(@RequestBody Faculty faculty) {
        return facultyRepository.save(faculty);
    }

    // ===== PARENT =====
    @PostMapping("/parent/register")
    public Parent registerParent(@RequestBody Parent parent) {
        return parentRepository.save(parent);
    }
}
