package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.ResourceType;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class Laboratory extends Resource {

    private String labNumber;
    private String supervisor;
    private Integer availableWorkstations;
    private String supportedActivities;

    @Override
    public ResourceType getType() {
        return ResourceType.LABORATORY;
    }

    @Override
    public void readForm(HttpServletRequest request) {
        super.readForm(request);
        labNumber = Convert.toText(request, "labNumber");
        supervisor = Convert.toText(request, "supervisor");
        availableWorkstations = Convert.toIntOrNull(request, "availableWorkstations");
        supportedActivities = Convert.toText(request, "supportedActivities");
    }

    @Override
    public String validate() {
        if (labNumber == null) return "Laboratory number is required.";
        if (supervisor == null) return "Laboratory supervisor is required.";
        if (availableWorkstations != null && availableWorkstations < 0) return "Available workstations must be a number, zero or more.";
        return super.validate();
    }

    @Override
    public List<Object> getParams() {
        List<Object> params = super.getParams();
        addParam(params, "LabNumber", labNumber);
        addParam(params, "Supervisor", supervisor);
        addParam(params, "AvailableWorkstations", availableWorkstations);
        addParam(params, "SupportedActivities", supportedActivities);
        return params;
    }

    @Override
    public Map<String, Object> getSpecificFields() {
        Map<String, Object> fields = new LinkedHashMap<>();
        fields.put("Laboratory Number", labNumber);
        fields.put("Laboratory Supervisor", supervisor);
        fields.put("Available Workstations", availableWorkstations);
        fields.put("Supported Activities", supportedActivities);
        return fields;
    }

    public String getLabNumber() { return labNumber; }
    public String getSupervisor() { return supervisor; }
    public Integer getAvailableWorkstations() { return availableWorkstations; }
    public String getSupportedActivities() { return supportedActivities; }
}
