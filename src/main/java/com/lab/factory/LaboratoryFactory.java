package com.lab.factory;

import com.lab.model.Laboratory;
import com.lab.model.Resource;

public class LaboratoryFactory extends ResourceFactory {

    @Override
    public Resource createResource() {
        return new Laboratory();
    }
}
