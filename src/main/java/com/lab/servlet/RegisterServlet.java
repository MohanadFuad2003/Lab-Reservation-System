package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.common.PasswordHasher;
import com.lab.data.Result;
import com.lab.model.Department;
import com.lab.model.Faculty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("facultyId", Convert.toInt(request, "facultyId"));
        request.setAttribute("departmentId", Convert.toInt(request, "departmentId"));
        request.setAttribute("faculties", db.getList("sp_Faculties_GetAll", Faculty.class));
        request.setAttribute("departments", db.getList("sp_Departments_GetAll", Department.class));
        showPage(request, response, "register");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fullName = Convert.toText(request, "fullName");
        String email = Convert.toText(request, "email");
        String universityId = Convert.toText(request, "universityId");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        Result result;
        if (fullName == null) {
            result = new Result("Full name is required.");
        } else if (email == null || !email.contains("@")) {
            result = new Result("Please write a valid email.");
        } else if (universityId == null) {
            result = new Result("University ID is required.");
        } else if (password == null || password.length() < 6) {
            result = new Result("Password must be 6 characters or more.");
        } else if (!password.equals(confirmPassword)) {
            result = new Result("The two passwords are not the same.");
        } else {
            result = db.execute("sp_Users_Register",
                    "FullName", fullName,
                    "Email", email,
                    "PasswordHash", PasswordHasher.hash(password),
                    "UniversityId", universityId,
                    "FacultyId", Convert.toInt(request, "facultyId"),
                    "DepartmentId", Convert.toInt(request, "departmentId"));
        }

        if (result.isSuccess()) {
            redirect(request, response, "/login", result, "Your account was created. You can log in now.");
        } else {
            request.setAttribute("error", result.getError());
            doGet(request, response);
        }
    }
}
