package com.lab.servlet;

import com.lab.model.ResourceStatistics;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/statistics")
public class StatisticsServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("statistics", db.getList("sp_Statistics_GetManaged", ResourceStatistics.class, "UserId", currentUserId(request)));
        showPage(request, response, "admin/statistics");
    }
}
