package com.lab.filter;

import com.lab.data.DataHelper;
import com.lab.model.User;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter extends HttpFilter {

    private final DataHelper db = new DataHelper();

    @Override
    protected void doFilter(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        String path = request.getServletPath();
        if (path.equals("/login") || path.equals("/register") || path.startsWith("/assets/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");
        if (user != null) {
            user = db.getOne("sp_Users_GetById", User.class, "UserId", user.getUserId());
        }
        if (user == null || user.isBlocked()) {
            session.removeAttribute("currentUser");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        session.setAttribute("currentUser", user);

        boolean allowed = true;
        if (path.startsWith("/admin/")) allowed = user.isManager();
        if (path.startsWith("/system/")) allowed = user.isSystemAdmin();

        if (!allowed) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        response.setHeader("Cache-Control", "no-store");
        chain.doFilter(request, response);
    }
}
