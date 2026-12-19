package com.lab.enums;

public enum AccessLevel {
    ALL_USERS(1, "All users"),
    SAME_FACULTY(2, "Users of the same faculty"),
    FACULTY_MEMBERS(3, "Faculty members only");

    private final int id;
    private final String label;

    AccessLevel(int id, String label) {
        this.id = id;
        this.label = label;
    }

    public int getId() { return id; }
    public String getLabel() { return label; }

    public static AccessLevel fromId(int id) {
        for (AccessLevel level : values()) {
            if (level.id == id) {
                return level;
            }
        }
        return null;
    }
}
