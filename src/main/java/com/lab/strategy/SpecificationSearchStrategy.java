package com.lab.strategy;

import com.lab.model.Resource;

public class SpecificationSearchStrategy implements SearchStrategy {

    private final String text;

    public SpecificationSearchStrategy(String text) {
        this.text = text;
    }

    @Override
    public boolean matches(Resource resource) {
        if (TextMatch.contains(resource.getDescription(), text)) {
            return true;
        }
        for (Object value : resource.getSpecificFields().values()) {
            if (value != null && TextMatch.contains(value.toString(), text)) {
                return true;
            }
        }
        return false;
    }
}
