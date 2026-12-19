package com.lab.enums;

public enum ReservationStatus {
    PENDING(1, "Pending Approval"),
    APPROVED(2, "Approved"),
    REJECTED(3, "Rejected"),
    CANCELLED(4, "Cancelled"),
    COMPLETED(5, "Completed");

    private final int id;
    private final String label;

    ReservationStatus(int id, String label) {
        this.id = id;
        this.label = label;
    }

    public int getId() { return id; }
    public String getLabel() { return label; }

    public static ReservationStatus fromId(int id) {
        for (ReservationStatus status : values()) {
            if (status.id == id) {
                return status;
            }
        }
        return null;
    }
}
