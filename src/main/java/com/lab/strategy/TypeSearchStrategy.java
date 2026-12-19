package com.lab.strategy;

import com.lab.enums.ResourceType;
import com.lab.model.Resource;

public class TypeSearchStrategy implements SearchStrategy {

    private final ResourceType type;

    public TypeSearchStrategy(ResourceType type) {
        this.type = type;
    }

    @Override
    public boolean matches(Resource resource) {
        return resource.getType() == type;
    }
}
