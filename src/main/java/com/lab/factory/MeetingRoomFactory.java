package com.lab.factory;

import com.lab.model.MeetingRoom;
import com.lab.model.Resource;

public class MeetingRoomFactory extends ResourceFactory {

    @Override
    public Resource createResource() {
        return new MeetingRoom();
    }
}
