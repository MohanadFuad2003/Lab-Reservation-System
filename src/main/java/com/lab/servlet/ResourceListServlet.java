package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.enums.ResourceStatus;
import com.lab.enums.ResourceType;
import com.lab.model.BusySlot;
import com.lab.model.Department;
import com.lab.model.Faculty;
import com.lab.model.Resource;
import com.lab.strategy.AvailabilitySearchStrategy;
import com.lab.strategy.CapacitySearchStrategy;
import com.lab.strategy.DateTimeSearchStrategy;
import com.lab.strategy.FacultyDepartmentSearchStrategy;
import com.lab.strategy.LocationSearchStrategy;
import com.lab.strategy.NameSearchStrategy;
import com.lab.strategy.ResourceSearch;
import com.lab.strategy.SpecificationSearchStrategy;
import com.lab.strategy.TypeSearchStrategy;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/resources")
public class ResourceListServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = Convert.toText(request, "name");
        ResourceType type = ResourceType.fromId(Convert.toInt(request, "type"));
        Integer facultyId = Convert.toIntOrNull(request, "facultyId");
        Integer departmentId = Convert.toIntOrNull(request, "departmentId");
        String location = Convert.toText(request, "location");
        ResourceStatus status = ResourceStatus.fromId(Convert.toInt(request, "status"));
        Integer minCapacity = Convert.toIntOrNull(request, "minCapacity");
        String specification = Convert.toText(request, "specification");
        LocalDateTime startAt = Convert.toDateTime(request, "date", "startTime");
        LocalDateTime endAt = Convert.toDateTime(request, "date", "endTime");

        ResourceSearch search = new ResourceSearch();
        if (name != null) search.add(new NameSearchStrategy(name));
        if (type != null) search.add(new TypeSearchStrategy(type));
        if (facultyId != null || departmentId != null) search.add(new FacultyDepartmentSearchStrategy(facultyId, departmentId));
        if (location != null) search.add(new LocationSearchStrategy(location));
        if (status != null) search.add(new AvailabilitySearchStrategy(status));
        if (minCapacity != null) search.add(new CapacitySearchStrategy(minCapacity));
        if (specification != null) search.add(new SpecificationSearchStrategy(specification));
        if (startAt != null && endAt != null) {
            List<BusySlot> busySlots = db.getList("sp_Resources_GetBusyIds", BusySlot.class, "StartAt", startAt, "EndAt", endAt);
            search.add(new DateTimeSearchStrategy(startAt, endAt, busySlots));
        }

        List<Resource> resources = db.getList("sp_Resources_GetVisible", Resource.class, "UserId", currentUserId(request));
        request.setAttribute("resources", search.run(resources));
        request.setAttribute("selectedType", type);
        request.setAttribute("selectedStatus", status);
        request.setAttribute("facultyId", facultyId);
        request.setAttribute("departmentId", departmentId);
        request.setAttribute("types", ResourceType.values());
        request.setAttribute("statuses", ResourceStatus.values());
        request.setAttribute("faculties", db.getList("sp_Faculties_GetAll", Faculty.class));
        request.setAttribute("departments", db.getList("sp_Departments_GetAll", Department.class));

        boolean timeWritten = Convert.toText(request, "date") != null || Convert.toText(request, "startTime") != null || Convert.toText(request, "endTime") != null;
        boolean timeCorrect = startAt != null && endAt != null && startAt.isBefore(endAt);
        if (timeWritten && !timeCorrect) {
            request.setAttribute("error", "To search by time, write the date, the start and the end (the end after the start).");
        }
        showPage(request, response, "resources/list");
    }
}
