package com.lab.factory;

import com.lab.model.Resource;
import com.lab.model.ScientificEquipment;

public class ScientificEquipmentFactory extends ResourceFactory {

    @Override
    public Resource createResource() {
        return new ScientificEquipment();
    }
}
