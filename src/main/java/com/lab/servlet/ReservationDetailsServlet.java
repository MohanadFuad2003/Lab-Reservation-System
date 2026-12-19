package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.model.Reservation;
import com.lab.model.ReservationHistory;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/reservations/details")
public class ReservationDetailsServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int reservationId = Convert.toInt(request, "id");
        Reservation reservation = db.getOne("sp_Reservations_GetById", Reservation.class, "UserId", currentUserId(request), "ReservationId", reservationId);

        if (reservation == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        request.setAttribute("reservation", reservation);
        request.setAttribute("history", db.getList("sp_Reservations_GetHistory", ReservationHistory.class, "ReservationId", reservationId));
        showPage(request, response, "reservations/details");
    }
}
