package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.model.ResourceImage;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/resources/image")
public class ResourceImageServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int resourceId = Convert.toInt(request, "id");
        ResourceImage image = db.getOne("sp_Resources_GetImage", ResourceImage.class, "UserId", currentUserId(request), "ResourceId", resourceId);

        if (image == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        response.setContentType(image.getImageType());
        response.getOutputStream().write(image.getImageData());
    }
}
