package com.lab.strategy;

import com.lab.enums.ResourceStatus;
import com.lab.model.Resource;

public class AvailabilitySearchStrategy implements SearchStrategy {

    private final ResourceStatus status;

    public AvailabilitySearchStrategy(ResourceStatus status) {
        this.status = status;
    }

    @Override
    public boolean matches(Resource resource) {
        return resource.getCurrentStatus() == status;
    }
}
