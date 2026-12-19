package com.lab.strategy;

import com.lab.model.Resource;

public class LocationSearchStrategy implements SearchStrategy {

    private final String location;

    public LocationSearchStrategy(String location) {
        this.location = location;
    }

    @Override
    public boolean matches(Resource resource) {
        return TextMatch.contains(resource.getLocation(), location);
    }
}
