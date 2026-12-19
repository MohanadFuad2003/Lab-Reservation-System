package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.common.PasswordHasher;
import com.lab.data.Result;
import com.lab.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        showPage(request, response, "profile");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if ("password".equals(request.getParameter("action"))) {
            changePassword(request, response);
        } else {
            updateProfile(request, response);
        }
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String fullName = Convert.toText(request, "fullName");

        Result result;
        if (fullName == null) {
            result = new Result("Full name is required.");
        } else {
            result = db.execute("sp_Users_UpdateProfile", "UserId", currentUserId(request), "FullName", fullName);
        }
        redirect(request, response, "/profile", result, "Your profile was updated.");
    }

    private void changePassword(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = currentUser(request);
        String oldPassword = request.getParameter("oldPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        Result result;
        if (!PasswordHasher.verify(oldPassword, user.getPasswordHash())) {
            result = new Result("The current password is wrong.");
        } else if (newPassword == null || newPassword.length() < 6) {
            result = new Result("Password must be 6 characters or more.");
        } else if (!newPassword.equals(confirmPassword)) {
            result = new Result("The two passwords are not the same.");
        } else {
            result = db.execute("sp_Users_ChangePassword", "UserId", user.getUserId(), "PasswordHash", PasswordHasher.hash(newPassword));
        }
        redirect(request, response, "/profile", result, "Your password was changed.");
    }
}
