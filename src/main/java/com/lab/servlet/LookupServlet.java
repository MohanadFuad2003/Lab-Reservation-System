package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.model.Category;
import com.lab.model.Department;
import com.lab.model.Faculty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/system/lookups")
public class LookupServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("faculties", db.getList("sp_Faculties_GetAll", Faculty.class));
        request.setAttribute("departments", db.getList("sp_Departments_GetAll", Department.class));
        request.setAttribute("categories", db.getList("sp_Categories_GetAll", Category.class));
        showPage(request, response, "system/lookups");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if ("delete".equals(request.getParameter("action"))) {
            delete(request, response);
        } else {
            save(request, response);
        }
    }

    private void save(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String kind = request.getParameter("kind");
        int id = Convert.toInt(request, "id");
        String name = Convert.toText(request, "name");

        Result result;
        if ("faculty".equals(kind)) {
            result = db.execute("sp_Faculties_Save", "FacultyId", id, "Name", name);
        } else if ("department".equals(kind)) {
            result = db.execute("sp_Departments_Save", "DepartmentId", id, "FacultyId", Convert.toInt(request, "facultyId"), "Name", name);
        } else {
            result = db.execute("sp_Categories_Save", "CategoryId", id, "Name", name);
        }
        redirect(request, response, "/system/lookups", result, "The item was saved.");
    }

    private void delete(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String kind = request.getParameter("kind");
        int id = Convert.toInt(request, "id");

        Result result;
        if ("faculty".equals(kind)) {
            result = db.execute("sp_Faculties_Delete", "FacultyId", id);
        } else if ("department".equals(kind)) {
            result = db.execute("sp_Departments_Delete", "DepartmentId", id);
        } else {
            result = db.execute("sp_Categories_Delete", "CategoryId", id);
        }
        redirect(request, response, "/system/lookups", result, "The item was deleted.");
    }
}
