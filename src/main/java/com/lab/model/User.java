package com.lab.model;

import com.lab.enums.Role;
import java.util.ArrayList;
import java.util.List;

public class User {

    private int userId;
    private String fullName;
    private String email;
    private String passwordHash;
    private String universityId;
    private String facultyName;
    private int departmentId;
    private String departmentName;
    private int roleId;
    private boolean isBlocked;

    public Role getRole() { return Role.fromId(roleId); }
    public boolean isReserver() { return getRole() == Role.STUDENT || getRole() == Role.FACULTY_MEMBER; }
    public boolean isManager() { return getRole() == Role.LAB_ADMIN || getRole() == Role.SYSTEM_ADMIN; }
    public boolean isSystemAdmin() { return getRole() == Role.SYSTEM_ADMIN; }

    public List<String> getPurposes() {
        List<String> purposes = new ArrayList<>();
        if (getRole() == Role.FACULTY_MEMBER) {
            purposes.add("Research");
            purposes.add("Teaching");
        } else {
            purposes.add("Study");
            purposes.add("Research");
        }
        return purposes;
    }

    public int getUserId() { return userId; }
    public String getFullName() { return fullName; }
    public String getEmail() { return email; }
    public String getPasswordHash() { return passwordHash; }
    public String getUniversityId() { return universityId; }
    public String getFacultyName() { return facultyName; }
    public int getDepartmentId() { return departmentId; }
    public String getDepartmentName() { return departmentName; }
    public boolean isBlocked() { return isBlocked; }
}
