package com.clubattendance.backend.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.clubattendance.backend.entity.Student;
import com.clubattendance.backend.entity.Faculty;
import com.clubattendance.backend.entity.Parent;
import com.clubattendance.backend.entity.Activity;
import com.clubattendance.backend.entity.Participation;
import com.clubattendance.backend.repository.StudentRepository;
import com.clubattendance.backend.repository.FacultyRepository;
import com.clubattendance.backend.repository.ParentRepository;
import com.clubattendance.backend.repository.ActivityRepository;
import com.clubattendance.backend.repository.ParticipationRepository;

import com.clubattendance.backend.dto.StudentAttendanceResponse;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
public class AuthController {

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private FacultyRepository facultyRepository;

    @Autowired
    private ParentRepository parentRepository;

    @Autowired
    private ActivityRepository activityRepository;

    @Autowired
    private ParticipationRepository participationRepository;

    // ============================================================
    // ======================= STUDENT ============================
    // ============================================================

    @PostMapping("/student/register")
    public Student registerStudent(@RequestBody Student student) {
        return studentRepository.save(student);
    }

    @PostMapping("/student/login")
    public Student loginStudent(@RequestBody Student request) {
        return studentRepository
                .findByEmailAndPassword(
                        request.getEmail(),
                        request.getPassword())
                .orElse(null);
    }

    // ===== STUDENT VIEW ALL ACTIVITIES =====
    @GetMapping("/student/activities")
    public List<Activity> getAllActivities() {
        return activityRepository.findAll();
    }

    // ===== STUDENT SUBMIT ACTIVITY =====
    @PostMapping("/student/submit")
    public Participation submitActivity(
            @RequestBody Participation participation) {

        boolean alreadyExists =
                participationRepository
                .existsByStudentRegNoAndActivityId(
                        participation.getStudentRegNo(),
                        participation.getActivityId());

        if (alreadyExists) {
            return null;
        }

        // 🔥 FETCH ACTIVITY FROM DB
        Activity activity =
                activityRepository
                .findById(participation.getActivityId())
                .orElse(null);

        if (activity != null) {

            // COPY ALL DETAILS PROPERLY

            participation.setActivityName(
                    activity.getActivityName());

            participation.setClubName(
                    activity.getClubName());

            participation.setFacultyName(
                    activity.getFacultyName());

            participation.setStartDate(
                    activity.getStartDate());

            participation.setEndDate(
                    activity.getEndDate());

            participation.setPlace(
                    activity.getPlace());
        }

        participation.setStatus("PENDING_FACULTY");

        return participationRepository.save(participation);
    }
    // ===== STUDENT VIEW ALL SUBMISSIONS =====
    @GetMapping("/student/submissions/{regNo}")
    public List<Participation> getStudentSubmissions(
            @PathVariable String regNo) {

        return participationRepository
                .findByStudentRegNo(regNo);
    }

    // ===== STUDENT VIEW FINAL APPROVED =====
    @GetMapping("/student/final/{regNo}")
    public List<Participation> getFinalApproved(
            @PathVariable String regNo) {

        return participationRepository
                .findByStudentRegNoAndStatus(
                        regNo,
                        "FINAL_APPROVED");   // ✅ FIXED
    }

    // ============================================================
    // ======================= FACULTY ============================
    // ============================================================

    @PostMapping("/faculty/register")
    public Faculty registerFaculty(@RequestBody Faculty faculty) {
        return facultyRepository.save(faculty);
    }

    @PostMapping("/faculty/login")
    public Faculty loginFaculty(@RequestBody Faculty request) {
        return facultyRepository
                .findByEmailAndPassword(
                        request.getEmail(),
                        request.getPassword())
                .orElse(null);
    }

    @PostMapping("/faculty/create-activity")
    public Activity createActivity(@RequestBody Activity activity) {
        return activityRepository.save(activity);
    }

    @GetMapping("/faculty/activities/{name}")
    public List<Activity> getActivitiesByFaculty(
            @PathVariable String name) {

        return activityRepository.findByFacultyName(name);
    }

    // ===== FACULTY VIEW PENDING =====
    @GetMapping("/faculty/pending/{facultyName}")
    public List<Participation> getFacultyPending(
            @PathVariable String facultyName) {

        return participationRepository
                .findByFacultyNameAndStatus(
                        facultyName,
                        "PENDING_FACULTY");
    }

    // ===== FACULTY APPROVE =====
    @PutMapping("/faculty/approve-to-parent/{id}")
    public Participation facultyApproveToParent(@PathVariable Long id) {

        Participation p =
                participationRepository.findById(id)
                .orElse(null);

        if (p != null &&
            p.getStatus().equals("PENDING_FACULTY")) {

            p.setStatus("PENDING_PARENT");
            return participationRepository.save(p);
        }

        return null;
    }

    // ===== FACULTY REJECT =====
    @PutMapping("/faculty/reject/{id}")
    public Participation facultyReject(@PathVariable Long id) {

        Participation p =
                participationRepository.findById(id)
                .orElse(null);

        if (p != null &&
            p.getStatus().equals("PENDING_FACULTY")) {

            p.setStatus("REJECTED_BY_FACULTY");
            return participationRepository.save(p);
        }

        return null;
    }

    // ============================================================
    // ======================== PARENT ============================
    // ============================================================

    @PostMapping("/parent/register")
    public Parent registerParent(@RequestBody Parent parent) {
        return parentRepository.save(parent);
    }

    @PostMapping("/parent/login")
    public Parent loginParent(@RequestBody Parent request) {

        return parentRepository
                .findByEmailAndPassword(
                        request.getEmail(),
                        request.getPassword())
                .orElse(null);
    }

    // ===== PARENT VIEW PENDING =====
    @GetMapping("/parent/pending")
    public List<Participation> getParentPending() {
        return participationRepository
                .findByStatus("PENDING_PARENT");
    }
    
 // ===== PARENT VIEW PENDING BY STUDENT REG NO =====
    @GetMapping("/parent/pending/{regNo}")
    public List<Participation> getParentPendingByStudent(
            @PathVariable String regNo) {

        return participationRepository
                .findByStudentRegNoAndStatus(
                        regNo,
                        "PENDING_PARENT");
    }

    // ===== PARENT APPROVE =====
    @PutMapping("/parent/approve/{id}")
    public Participation parentApprove(
            @PathVariable Long id) {

        Participation p =
                participationRepository.findById(id)
                .orElse(null);

        if (p != null &&
            p.getStatus().equals("PENDING_PARENT")) {

            p.setStatus("FINAL_APPROVED");
            return participationRepository.save(p);
        }

        return null;
    }

    // ===== PARENT REJECT =====
    @PutMapping("/parent/reject/{id}")
    public Participation parentReject(
            @PathVariable Long id) {

        Participation p =
                participationRepository.findById(id)
                .orElse(null);

        if (p != null &&
            p.getStatus().equals("PENDING_PARENT")) {

            p.setStatus("REJECTED_BY_PARENT");
            return participationRepository.save(p);
        }

        return null;
    }
    
 // ================= GET FACULTY PROFILE =================

    @GetMapping("/faculty/profile/{email}")
    public Faculty getFacultyProfile(
            @PathVariable String email) {

        return facultyRepository
                .findByEmail(email)
                .orElse(null);
    }

    // ============================================================
    // ==================== RESET PASSWORD ========================
    // ============================================================

    @PutMapping("/student/reset-password")
    public ResponseEntity<?> resetStudentPassword(@RequestBody Student request) {

        Student student = studentRepository
                .findByEmail(request.getEmail())
                .orElse(null);

        if (student == null) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body("Email not found");
        }

        student.setPassword(request.getPassword());
        studentRepository.save(student);

        return ResponseEntity.ok("Password updated successfully");
    }

    @PutMapping("/faculty/reset-password")
    public ResponseEntity<?> resetFacultyPassword(@RequestBody Faculty request) {

        Faculty faculty = facultyRepository
                .findByEmail(request.getEmail())
                .orElse(null);

        if (faculty == null) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body("Email not found");
        }

        faculty.setPassword(request.getPassword());
        facultyRepository.save(faculty);

        return ResponseEntity.ok("Password updated successfully");
    }

    @PutMapping("/parent/reset-password")
    public ResponseEntity<?> resetParentPassword(@RequestBody Parent request) {

        Parent parent = parentRepository
                .findByEmail(request.getEmail())
                .orElse(null);

        if (parent == null) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body("Email not found");
        }

        parent.setPassword(request.getPassword());
        parentRepository.save(parent);

        return ResponseEntity.ok("Password updated successfully");
    }

       
    
 // ================= STUDENT MY PARTICIPATIONS =================

    @GetMapping("/student/participations/{regNo}")
    public List<Participation> getStudentParticipations(
            @PathVariable String regNo) {

        return participationRepository
                .findByStudentRegNo(regNo);
    }
    
 // ================= STUDENT PROFILE =================

    @GetMapping("/student/profile/{email}")
    public Student getStudentProfile(
            @PathVariable String email) {

        return studentRepository
                .findByEmail(email)
                .orElse(null);
    }
    
 // ============================================================
 // =============== FACULTY ATTENDANCE SEARCH ==================
 // ============================================================

 @GetMapping("/faculty/student/{regNo}")
 public StudentAttendanceResponse getStudentAttendance(
         @PathVariable String regNo) {

     // 🔍 Find student by Reg No (trim for safety)
     Student student = studentRepository
             .findAll()
             .stream()
             .filter(s -> s.getRegNo() != null &&
                          s.getRegNo().equalsIgnoreCase(regNo.trim()))
             .findFirst()
             .orElse(null);

     if (student == null) {
         return null;
     }

     // ✅ Get only FINAL_APPROVED events
     List<Participation> approvedEvents =
             participationRepository
                     .findByStudentRegNoAndStatus(
                             student.getRegNo(),
                             "FINAL_APPROVED");

     // 📦 Return structured response using DTO
     return new StudentAttendanceResponse(
             student.getName(),
             student.getRegNo(),
             student.getEmail(),
             approvedEvents.size(),
             approvedEvents
     );
 }
 
//================= GET FACULTY PROFILE =================

 @GetMapping("/parent/profile/{email}")
 public Parent getParentProfile(
         @PathVariable String email) {

     return parentRepository
             .findByEmail(email)
             .orElse(null);
 }
}