package com.lab.enums;

public enum ResourceStatus {
    AVAILABLE(1, "Available"),
    UNAVAILABLE(2, "Unavailable"),
    UNDER_MAINTENANCE(3, "Under Maintenance"),
    INACTIVE(4, "Inactive");

    private final int id;
    private final String label;

    ResourceStatus(int id, String label) {
        this.id = id;
        this.label = label;
    }

    public int getId() { return id; }
    public String getLabel() { return label; }

    public static ResourceStatus fromId(int id) {
        for (ResourceStatus status : values()) {
            if (status.id == id) {
                return status;
            }
        }
        return null;
    }
}
