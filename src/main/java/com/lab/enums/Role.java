package com.lab.enums;

public enum Role {
    STUDENT(1, "Student"),
    FACULTY_MEMBER(2, "Faculty Member"),
    LAB_ADMIN(3, "Laboratory Administrator"),
    SYSTEM_ADMIN(4, "System Administrator");

    private final int id;
    private final String label;

    Role(int id, String label) {
        this.id = id;
        this.label = label;
    }

    public int getId() { return id; }
    public String getLabel() { return label; }

    public static Role fromId(int id) {
        for (Role role : values()) {
            if (role.id == id) {
                return role;
            }
        }
        return null;
    }
}
