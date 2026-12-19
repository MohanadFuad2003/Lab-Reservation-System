package com.lab.factory;

import com.lab.enums.ResourceType;
import com.lab.model.Resource;

public abstract class ResourceFactory {

    public abstract Resource createResource();

    public static ResourceFactory getFactory(ResourceType type) {
        switch (type) {
            case LABORATORY:
                return new LaboratoryFactory();
            case COMPUTER_WORKSTATION:
                return new ComputerWorkstationFactory();
            case SCIENTIFIC_EQUIPMENT:
                return new ScientificEquipmentFactory();
            case MEETING_ROOM:
                return new MeetingRoomFactory();
            default:
                throw new IllegalArgumentException("Unknown resource type: " + type);
        }
    }
}
