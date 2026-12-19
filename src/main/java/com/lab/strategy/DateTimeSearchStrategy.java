package com.lab.strategy;

import com.lab.enums.ResourceStatus;
import com.lab.model.BusySlot;
import com.lab.model.Resource;
import java.time.LocalDateTime;
import java.util.List;

public class DateTimeSearchStrategy implements SearchStrategy {

    private final LocalDateTime startAt;
    private final LocalDateTime endAt;
    private final List<BusySlot> busySlots;

    public DateTimeSearchStrategy(LocalDateTime startAt, LocalDateTime endAt, List<BusySlot> busySlots) {
        this.startAt = startAt;
        this.endAt = endAt;
        this.busySlots = busySlots;
    }

    @Override
    public boolean matches(Resource resource) {
        if (resource.getStatus() != ResourceStatus.AVAILABLE) return false;
        if (startAt.toLocalTime().isBefore(resource.getOpenTime())) return false;
        if (endAt.toLocalTime().isAfter(resource.getCloseTime())) return false;

        for (BusySlot slot : busySlots) {
            if (slot.getResourceId() == resource.getResourceId()) {
                return false;
            }
        }
        return true;
    }
}
