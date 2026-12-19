package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.ResourceType;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class MeetingRoom extends Resource {

    private String roomNumber;
    private Integer seatingCapacity;
    private String availableFacilities;

    @Override
    public ResourceType getType() {
        return ResourceType.MEETING_ROOM;
    }

    @Override
    public void readForm(HttpServletRequest request) {
        super.readForm(request);
        roomNumber = Convert.toText(request, "roomNumber");
        seatingCapacity = Convert.toIntOrNull(request, "seatingCapacity");
        availableFacilities = Convert.toText(request, "availableFacilities");
    }

    @Override
    public String validate() {
        if (roomNumber == null) return "Room number is required.";
        if (seatingCapacity == null || seatingCapacity < 1) return "Seating capacity must be a number greater than zero.";
        return super.validate();
    }

    @Override
    public List<Object> getParams() {
        List<Object> params = super.getParams();
        addParam(params, "RoomNumber", roomNumber);
        addParam(params, "SeatingCapacity", seatingCapacity);
        addParam(params, "AvailableFacilities", availableFacilities);
        return params;
    }

    @Override
    public Map<String, Object> getSpecificFields() {
        Map<String, Object> fields = new LinkedHashMap<>();
        fields.put("Room Number", roomNumber);
        fields.put("Seating Capacity", seatingCapacity);
        fields.put("Available Facilities", availableFacilities);
        return fields;
    }

    public String getRoomNumber() { return roomNumber; }
    public Integer getSeatingCapacity() { return seatingCapacity; }
    public String getAvailableFacilities() { return availableFacilities; }
}
