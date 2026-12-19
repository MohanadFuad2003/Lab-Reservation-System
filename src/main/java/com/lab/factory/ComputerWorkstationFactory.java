package com.lab.factory;

import com.lab.model.ComputerWorkstation;
import com.lab.model.Resource;

public class ComputerWorkstationFactory extends ResourceFactory {

    @Override
    public Resource createResource() {
        return new ComputerWorkstation();
    }
}
