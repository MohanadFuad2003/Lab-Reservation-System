package com.lab.servlet;

import com.lab.data.DataHelper;
import com.lab.data.Result;
import com.lab.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public abstract class BaseServlet extends HttpServlet {

    protected final DataHelper db = new DataHelper();

    protected User currentUser(HttpServletRequest request) {
        return (User) request.getSession().getAttribute("currentUser");
    }

    protected int currentUserId(HttpServletRequest request) {
        return currentUser(request).getUserId();
    }

    protected void showPage(HttpServletRequest request, HttpServletResponse response, String page)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/" + page + ".jsp").forward(request, response);
    }

    protected void redirect(HttpServletRequest request, HttpServletResponse response, String path) throws IOException {
        response.sendRedirect(request.getContextPath() + path);
    }

    protected void redirect(HttpServletRequest request, HttpServletResponse response, String path,
            Result result, String successMessage) throws IOException {
        if (result.isSuccess()) {
            request.getSession().setAttribute("successMessage", successMessage);
        } else {
            request.getSession().setAttribute("errorMessage", result.getError());
        }
        redirect(request, response, path);
    }
}
