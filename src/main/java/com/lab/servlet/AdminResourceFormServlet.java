package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.enums.AccessLevel;
import com.lab.enums.ResourceType;
import com.lab.factory.ResourceFactory;
import com.lab.model.Category;
import com.lab.model.Department;
import com.lab.model.Resource;
import com.lab.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.util.List;
import javax.imageio.ImageIO;

@WebServlet("/admin/resources/form")
@MultipartConfig
public class AdminResourceFormServlet extends BaseServlet {

    private static final int MAX_IMAGE_SIZE = 5 * 1024 * 1024;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int resourceId = Convert.toInt(request, "id");
        ResourceType type = ResourceType.fromId(Convert.toInt(request, "type"));
        User user = currentUser(request);
        Resource resource = null;

        if (resourceId > 0) {
            resource = db.getOne("sp_Resources_GetById", Resource.class, "UserId", user.getUserId(), "ResourceId", resourceId);
        } else if (type != null) {
            resource = ResourceFactory.getFactory(type).createResource();
            resource.setDepartmentId(user.getDepartmentId());
        }

        if (resource == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        showForm(request, response, resource);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = currentUser(request);
        ResourceType type = ResourceType.fromId(Convert.toInt(request, "type"));
        if (type == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        Resource resource = ResourceFactory.getFactory(type).createResource();
        resource.readForm(request);
        if (!user.isSystemAdmin()) {
            resource.setDepartmentId(user.getDepartmentId());
        }

        Part image = request.getPart("image");
        boolean hasImage = image != null && image.getSize() > 0;

        String error = resource.validate();
        if (error == null && hasImage) {
            error = validateImage(image);
        }

        if (error == null) {
            List<Object> params = resource.getParams();
            params.add("UserId");
            params.add(user.getUserId());
            if (hasImage) {
                params.add("ImageType");
                params.add(image.getContentType());
                params.add("ImageData");
                params.add(image.getInputStream().readAllBytes());
            }
            Result result = db.execute("sp_Resources_Save", params.toArray());
            error = result.getError();
        }

        if (error == null) {
            redirect(request, response, "/admin/resources", new Result(), "The resource was saved.");
        } else {
            request.setAttribute("error", error);
            showForm(request, response, resource);
        }
    }

    private String validateImage(Part image) {
        String type = image.getContentType();
        if (image.getSize() > MAX_IMAGE_SIZE) {
            return "The image must not be larger than 5 MB.";
        }
        if (!"image/jpeg".equals(type) && !"image/png".equals(type)) {
            return "The image must be a JPG or PNG file.";
        }
        try {
            if (ImageIO.read(image.getInputStream()) == null) {
                return "The file is not a valid image.";
            }
        } catch (IOException e) {
            return "The file is not a valid image.";
        }
        return null;
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response, Resource resource) throws ServletException, IOException {
        request.setAttribute("resource", resource);
        request.setAttribute("departments", db.getList("sp_Departments_GetAll", Department.class));
        request.setAttribute("categories", db.getList("sp_Categories_GetAll", Category.class));
        request.setAttribute("accessLevels", AccessLevel.values());
        showPage(request, response, "admin/resource-form");
    }
}
