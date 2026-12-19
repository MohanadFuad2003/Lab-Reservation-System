package com.lab.model;

import com.lab.common.Convert;
import java.time.LocalDateTime;

public class Maintenance {

    private int maintenanceId;
    private String resourceName;
    private LocalDateTime startAt;
    private LocalDateTime endAt;
    private String reason;

    public boolean isFinished() { return endAt.isBefore(LocalDateTime.now()); }
    public String getStartText() { return Convert.toText(startAt); }
    public String getEndText() { return Convert.toText(endAt); }

    public int getMaintenanceId() { return maintenanceId; }
    public String getResourceName() { return resourceName; }
    public String getReason() { return reason; }
}
