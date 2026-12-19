package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.AccessLevel;
import com.lab.enums.ResourceStatus;
import com.lab.enums.ResourceType;
import jakarta.servlet.http.HttpServletRequest;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public abstract class Resource {

    private int resourceId;
    private String name;
    private String description;
    private Integer categoryId;
    private String categoryName;
    private int facultyId;
    private String facultyName;
    private int departmentId;
    private String departmentName;
    private String location;
    private Integer capacity;
    private int statusId;
    private int currentStatusId;
    private int accessLevel;
    private LocalTime openTime;
    private LocalTime closeTime;
    private boolean hasImage;

    public abstract ResourceType getType();

    public abstract Map<String, Object> getSpecificFields();

    public void readForm(HttpServletRequest request) {
        resourceId = Convert.toInt(request, "resourceId");
        name = Convert.toText(request, "name");
        description = Convert.toText(request, "description");
        categoryId = Convert.toIntOrNull(request, "categoryId");
        departmentId = Convert.toInt(request, "departmentId");
        location = Convert.toText(request, "location");
        capacity = Convert.toIntOrNull(request, "capacity");
        accessLevel = Convert.toInt(request, "accessLevel");
        openTime = Convert.toTime(request, "openTime");
        closeTime = Convert.toTime(request, "closeTime");
    }

    public String validate() {
        if (name == null) return "Name is required.";
        if (location == null) return "Location is required.";
        if (capacity != null && capacity < 1) return "Capacity must be a number greater than zero.";
        if (AccessLevel.fromId(accessLevel) == null) return "Please choose who can access the resource.";
        if (openTime == null || closeTime == null) return "Operating hours are required.";
        if (!openTime.isBefore(closeTime)) return "The open time must be before the close time.";
        return null;
    }

    public List<Object> getParams() {
        List<Object> params = new ArrayList<>();
        addParam(params, "ResourceId", resourceId);
        addParam(params, "TypeId", getType().getId());
        addParam(params, "Name", name);
        addParam(params, "Description", description);
        addParam(params, "CategoryId", categoryId);
        addParam(params, "DepartmentId", departmentId);
        addParam(params, "Location", location);
        addParam(params, "Capacity", capacity);
        addParam(params, "AccessLevel", accessLevel);
        addParam(params, "OpenTime", openTime);
        addParam(params, "CloseTime", closeTime);
        return params;
    }

    protected void addParam(List<Object> params, String name, Object value) {
        params.add(name);
        params.add(value);
    }

    public ResourceStatus getStatus() { return ResourceStatus.fromId(statusId); }
    public ResourceStatus getCurrentStatus() { return ResourceStatus.fromId(currentStatusId); }

    public int getResourceId() { return resourceId; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public Integer getCategoryId() { return categoryId; }
    public String getCategoryName() { return categoryName; }
    public int getFacultyId() { return facultyId; }
    public String getFacultyName() { return facultyName; }
    public int getDepartmentId() { return departmentId; }
    public void setDepartmentId(int departmentId) { this.departmentId = departmentId; }
    public String getDepartmentName() { return departmentName; }
    public String getLocation() { return location; }
    public Integer getCapacity() { return capacity; }
    public int getAccessLevel() { return accessLevel; }
    public LocalTime getOpenTime() { return openTime; }
    public LocalTime getCloseTime() { return closeTime; }
    public boolean isHasImage() { return hasImage; }
}
