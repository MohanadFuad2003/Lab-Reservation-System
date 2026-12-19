package com.lab.common;

import jakarta.servlet.http.HttpServletRequest;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

public class Convert {

    public static String toText(HttpServletRequest request, String name) {
        String value = request.getParameter(name);
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        return value.trim();
    }

    public static int toInt(HttpServletRequest request, String name) {
        try {
            return Integer.parseInt(request.getParameter(name));
        } catch (Exception e) {
            return 0;
        }
    }

    public static Integer toIntOrNull(HttpServletRequest request, String name) {
        String value = toText(request, name);
        if (value == null) {
            return null;
        }
        try {
            return Integer.parseInt(value);
        } catch (Exception e) {
            return -1;
        }
    }

    public static LocalTime toTime(HttpServletRequest request, String name) {
        try {
            return LocalTime.parse(request.getParameter(name));
        } catch (Exception e) {
            return null;
        }
    }

    public static LocalDateTime toDateTime(HttpServletRequest request, String dateName, String timeName) {
        try {
            LocalDate date = LocalDate.parse(request.getParameter(dateName));
            LocalTime time = LocalTime.parse(request.getParameter(timeName));
            return LocalDateTime.of(date, time);
        } catch (Exception e) {
            return null;
        }
    }

    public static String toText(LocalDateTime value) {
        return value.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
    }
}
