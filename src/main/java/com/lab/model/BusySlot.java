package com.lab.model;

import com.lab.common.Convert;
import java.time.LocalDateTime;

public class BusySlot {

    private int resourceId;
    private LocalDateTime startAt;
    private LocalDateTime endAt;
    private String title;

    public int getResourceId() { return resourceId; }
    public String getStartText() { return Convert.toText(startAt); }
    public String getEndText() { return Convert.toText(endAt); }
    public String getTitle() { return title; }
}
