package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.common.PasswordHasher;
import com.lab.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (currentUser(request) != null) {
            redirect(request, response, "/home");
        } else {
            showPage(request, response, "login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = Convert.toText(request, "email");
        String password = request.getParameter("password");
        User user = db.getOne("sp_Users_GetByEmail", User.class, "Email", email);

        String error = null;
        if (user == null || !PasswordHasher.verify(password, user.getPasswordHash())) {
            error = "Email or password is wrong.";
        } else if (user.isBlocked()) {
            error = "Your account is blocked. Please contact the administrator.";
        }

        if (error != null) {
            request.setAttribute("error", error);
            showPage(request, response, "login");
            return;
        }
        request.getSession().invalidate();
        request.getSession().setAttribute("currentUser", user);
        redirect(request, response, "/home");
    }
}
