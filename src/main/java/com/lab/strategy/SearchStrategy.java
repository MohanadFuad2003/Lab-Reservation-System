package com.lab.strategy;

import com.lab.model.Resource;

public interface SearchStrategy {

    boolean matches(Resource resource);
}
