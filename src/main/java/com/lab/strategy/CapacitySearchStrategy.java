package com.lab.strategy;

import com.lab.model.Resource;

public class CapacitySearchStrategy implements SearchStrategy {

    private final int minCapacity;

    public CapacitySearchStrategy(int minCapacity) {
        this.minCapacity = minCapacity;
    }

    @Override
    public boolean matches(Resource resource) {
        return resource.getCapacity() != null && resource.getCapacity() >= minCapacity;
    }
}
