package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.ReservationStatus;
import java.time.LocalDateTime;

public class ReservationHistory {

    private int oldStatusId;
    private int newStatusId;
    private String changedByName;
    private LocalDateTime changedAt;

    public ReservationStatus getOldStatus() { return ReservationStatus.fromId(oldStatusId); }
    public ReservationStatus getNewStatus() { return ReservationStatus.fromId(newStatusId); }
    public String getChangedByName() { return changedByName; }
    public String getChangedText() { return Convert.toText(changedAt); }
}
