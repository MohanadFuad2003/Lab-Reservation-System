package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.model.BusySlot;
import com.lab.model.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/resources/details")
public class ResourceDetailsServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int resourceId = Convert.toInt(request, "id");
        Resource resource = db.getOne("sp_Resources_GetById", Resource.class, "UserId", currentUserId(request), "ResourceId", resourceId);

        if (resource == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        request.setAttribute("resource", resource);
        request.setAttribute("schedule", db.getList("sp_Resources_GetSchedule", BusySlot.class, "ResourceId", resourceId));
        showPage(request, response, "resources/details");
    }
}
