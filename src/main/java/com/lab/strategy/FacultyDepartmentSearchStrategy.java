package com.lab.strategy;

import com.lab.model.Resource;

public class FacultyDepartmentSearchStrategy implements SearchStrategy {

    private final Integer facultyId;
    private final Integer departmentId;

    public FacultyDepartmentSearchStrategy(Integer facultyId, Integer departmentId) {
        this.facultyId = facultyId;
        this.departmentId = departmentId;
    }

    @Override
    public boolean matches(Resource resource) {
        if (facultyId != null && resource.getFacultyId() != facultyId) return false;
        if (departmentId != null && resource.getDepartmentId() != departmentId) return false;
        return true;
    }
}
