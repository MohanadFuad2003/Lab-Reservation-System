package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.enums.ResourceStatus;
import com.lab.enums.ResourceType;
import com.lab.model.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/resources")
public class AdminResourceServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("resources", db.getList("sp_Resources_GetManaged", Resource.class, "UserId", currentUserId(request)));
        request.setAttribute("types", ResourceType.values());
        request.setAttribute("statuses", ResourceStatus.values());
        showPage(request, response, "admin/resources");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int userId = currentUserId(request);
        int resourceId = Convert.toInt(request, "resourceId");

        if ("delete".equals(request.getParameter("action"))) {
            Result result = db.execute("sp_Resources_Delete", "UserId", userId, "ResourceId", resourceId);
            redirect(request, response, "/admin/resources", result, "The resource was deleted.");
        } else {
            int statusId = Convert.toInt(request, "status");
            Result result = db.execute("sp_Resources_SetStatus", "UserId", userId, "ResourceId", resourceId, "StatusId", statusId);
            redirect(request, response, "/admin/resources", result, "The status was changed.");
        }
    }
}
