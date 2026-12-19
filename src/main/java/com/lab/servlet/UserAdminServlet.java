package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.enums.Role;
import com.lab.model.Department;
import com.lab.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/system/users")
public class UserAdminServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("users", db.getList("sp_Users_GetAll", User.class));
        request.setAttribute("roles", Role.values());
        request.setAttribute("departments", db.getList("sp_Departments_GetAll", Department.class));
        showPage(request, response, "system/users");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int userId = Convert.toInt(request, "userId");
        String action = request.getParameter("action");
        Result result;
        String message = "";

        if (userId == currentUserId(request)) {
            result = new Result("You cannot do this action on your own account.");
        } else if ("block".equals(action)) {
            result = db.execute("sp_Users_SetBlocked", "UserId", userId, "IsBlocked", true);
            message = "The account was blocked.";
        } else if ("unblock".equals(action)) {
            result = db.execute("sp_Users_SetBlocked", "UserId", userId, "IsBlocked", false);
            message = "The account was unblocked.";
        } else if ("delete".equals(action)) {
            result = db.execute("sp_Users_Delete", "UserId", userId, "DeletedBy", currentUserId(request));
            message = "The user was deleted.";
        } else {
            result = db.execute("sp_Users_ChangeRole",
                    "UserId", userId,
                    "RoleId", Convert.toInt(request, "roleId"),
                    "DepartmentId", Convert.toInt(request, "departmentId"));
            message = "The user was updated.";
        }
        redirect(request, response, "/system/users", result, message);
    }
}
