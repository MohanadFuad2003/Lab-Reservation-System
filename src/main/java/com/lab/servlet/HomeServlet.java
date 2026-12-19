package com.lab.servlet;

import com.lab.model.Dashboard;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/home")
public class HomeServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("dashboard", db.getOne("sp_Dashboard_Get", Dashboard.class, "UserId", currentUserId(request)));
        showPage(request, response, "home");
    }
}
