package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.model.Maintenance;
import com.lab.model.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/admin/maintenance")
public class MaintenanceServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = currentUserId(request);
        request.setAttribute("maintenanceList", db.getList("sp_Maintenance_GetManaged", Maintenance.class, "UserId", userId));
        request.setAttribute("resources", db.getList("sp_Resources_GetManaged", Resource.class, "UserId", userId));
        showPage(request, response, "admin/maintenance");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if ("cancel".equals(request.getParameter("action"))) {
            cancel(request, response);
        } else {
            create(request, response);
        }
    }

    private void create(HttpServletRequest request, HttpServletResponse response) throws IOException {
        LocalDateTime startAt = Convert.toDateTime(request, "startDate", "startTime");
        LocalDateTime endAt = Convert.toDateTime(request, "endDate", "endTime");
        String reason = Convert.toText(request, "reason");

        Result result;
        if (startAt == null || endAt == null) {
            result = new Result("Please choose the start and the end.");
        } else if (reason == null) {
            result = new Result("Reason is required.");
        } else {
            result = db.execute("sp_Maintenance_Create",
                    "UserId", currentUserId(request),
                    "ResourceId", Convert.toInt(request, "resourceId"),
                    "StartAt", startAt,
                    "EndAt", endAt,
                    "Reason", reason);
        }
        redirect(request, response, "/admin/maintenance", result, "The maintenance was scheduled.");
    }

    private void cancel(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Result result = db.execute("sp_Maintenance_Cancel",
                "UserId", currentUserId(request),
                "MaintenanceId", Convert.toInt(request, "maintenanceId"));
        redirect(request, response, "/admin/maintenance", result, "The maintenance was cancelled.");
    }
}
