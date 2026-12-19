package com.lab.enums;

public enum ResourceType {
    LABORATORY(1, "Laboratory"),
    COMPUTER_WORKSTATION(2, "Computer Workstation"),
    SCIENTIFIC_EQUIPMENT(3, "Scientific Equipment"),
    MEETING_ROOM(4, "Meeting Room");

    private final int id;
    private final String label;

    ResourceType(int id, String label) {
        this.id = id;
        this.label = label;
    }

    public int getId() { return id; }
    public String getLabel() { return label; }

    public static ResourceType fromId(int id) {
        for (ResourceType type : values()) {
            if (type.id == id) {
                return type;
            }
        }
        return null;
    }
}
