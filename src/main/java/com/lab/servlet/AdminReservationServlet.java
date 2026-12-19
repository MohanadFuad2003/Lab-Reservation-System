package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.enums.ReservationStatus;
import com.lab.model.Reservation;
import com.lab.model.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/reservations")
public class AdminReservationServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = currentUserId(request);
        Integer statusId = Convert.toIntOrNull(request, "status");
        Integer resourceId = Convert.toIntOrNull(request, "resourceId");

        request.setAttribute("reservations", db.getList("sp_Reservations_GetManaged", Reservation.class,
                "UserId", userId, "StatusId", statusId, "ResourceId", resourceId));
        request.setAttribute("resources", db.getList("sp_Resources_GetManaged", Resource.class, "UserId", userId));
        request.setAttribute("statuses", ReservationStatus.values());
        request.setAttribute("statusId", statusId);
        request.setAttribute("resourceId", resourceId);
        showPage(request, response, "admin/reservations");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String action = request.getParameter("action");

        if ("approve".equals(action)) {
            changeStatus(request, response, ReservationStatus.APPROVED, "The reservation was approved.");
        } else if ("reject".equals(action)) {
            changeStatus(request, response, ReservationStatus.REJECTED, "The reservation was rejected.");
        } else if ("cancel".equals(action)) {
            changeStatus(request, response, ReservationStatus.CANCELLED, "The reservation was cancelled.");
        } else if ("complete".equals(action)) {
            changeStatus(request, response, ReservationStatus.COMPLETED, "The reservation was completed.");
        } else {
            redirect(request, response, "/admin/reservations");
        }
    }

    private void changeStatus(HttpServletRequest request, HttpServletResponse response,
            ReservationStatus newStatus, String message) throws IOException {
        Result result = db.execute("sp_Reservations_ChangeStatus",
                "UserId", currentUserId(request),
                "ReservationId", Convert.toInt(request, "reservationId"),
                "NewStatusId", newStatus.getId(),
                "Reason", Convert.toText(request, "reason"));
        redirect(request, response, "/admin/reservations", result, message);
    }
}
