package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.ReservationStatus;
import java.time.LocalDateTime;

public class Reservation {

    private int reservationId;
    private String resourceName;
    private String location;
    private String userName;
    private String userEmail;
    private LocalDateTime startAt;
    private LocalDateTime endAt;
    private String purpose;
    private int statusId;
    private String rejectionReason;
    private LocalDateTime createdAt;

    public ReservationStatus getStatus() { return ReservationStatus.fromId(statusId); }
    public boolean isPending() { return getStatus() == ReservationStatus.PENDING; }
    public boolean isApproved() { return getStatus() == ReservationStatus.APPROVED; }
    public boolean isStarted() { return startAt.isBefore(LocalDateTime.now()); }

    public String getStartText() { return Convert.toText(startAt); }
    public String getEndText() { return Convert.toText(endAt); }
    public String getCreatedText() { return Convert.toText(createdAt); }

    public int getReservationId() { return reservationId; }
    public String getResourceName() { return resourceName; }
    public String getLocation() { return location; }
    public String getUserName() { return userName; }
    public String getUserEmail() { return userEmail; }
    public String getPurpose() { return purpose; }
    public String getRejectionReason() { return rejectionReason; }
}
