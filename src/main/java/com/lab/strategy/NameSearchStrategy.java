package com.lab.strategy;

import com.lab.model.Resource;

public class NameSearchStrategy implements SearchStrategy {

    private final String name;

    public NameSearchStrategy(String name) {
        this.name = name;
    }

    @Override
    public boolean matches(Resource resource) {
        return TextMatch.contains(resource.getName(), name);
    }
}
