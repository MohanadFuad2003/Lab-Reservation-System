package com.lab.model;

import com.lab.enums.ResourceType;

public class ResourceStatistics {

    private int resourceId;
    private String resourceName;
    private int typeId;
    private int totalCount;
    private int pendingCount;
    private int approvedCount;
    private int rejectedCount;
    private int cancelledCount;
    private int completedCount;
    private double utilization;

    public ResourceType getType() { return ResourceType.fromId(typeId); }
    public int getResourceId() { return resourceId; }
    public String getResourceName() { return resourceName; }
    public int getTotalCount() { return totalCount; }
    public int getPendingCount() { return pendingCount; }
    public int getApprovedCount() { return approvedCount; }
    public int getRejectedCount() { return rejectedCount; }
    public int getCancelledCount() { return cancelledCount; }
    public int getCompletedCount() { return completedCount; }
    public double getUtilization() { return utilization; }
}
