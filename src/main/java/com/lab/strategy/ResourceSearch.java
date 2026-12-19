package com.lab.strategy;

import com.lab.model.Resource;
import java.util.ArrayList;
import java.util.List;

public class ResourceSearch {

    private final List<SearchStrategy> strategies = new ArrayList<>();

    public void add(SearchStrategy strategy) {
        strategies.add(strategy);
    }

    public List<Resource> run(List<Resource> resources) {
        List<Resource> result = new ArrayList<>();
        for (Resource resource : resources) {
            if (matchesAll(resource)) {
                result.add(resource);
            }
        }
        return result;
    }

    private boolean matchesAll(Resource resource) {
        for (SearchStrategy strategy : strategies) {
            if (!strategy.matches(resource)) {
                return false;
            }
        }
        return true;
    }
}
