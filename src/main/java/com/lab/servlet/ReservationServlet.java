package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.enums.ReservationStatus;
import com.lab.model.Reservation;
import com.lab.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/reservations")
public class ReservationServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("reservations", db.getList("sp_Reservations_GetByUser", Reservation.class, "UserId", currentUserId(request)));
        showPage(request, response, "reservations/my");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if ("cancel".equals(request.getParameter("action"))) {
            cancel(request, response);
        } else {
            create(request, response);
        }
    }

    private void create(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = currentUser(request);
        int resourceId = Convert.toInt(request, "resourceId");
        LocalDateTime startAt = Convert.toDateTime(request, "date", "startTime");
        LocalDateTime endAt = Convert.toDateTime(request, "date", "endTime");
        String purpose = Convert.toText(request, "purpose");

        Result result;
        if (startAt == null || endAt == null) {
            result = new Result("Please choose the date, the start time and the end time.");
        } else if (!user.getPurposes().contains(purpose)) {
            result = new Result("Please choose a valid purpose.");
        } else {
            result = db.execute("sp_Reservations_Create",
                    "UserId", user.getUserId(),
                    "ResourceId", resourceId,
                    "StartAt", startAt,
                    "EndAt", endAt,
                    "Purpose", purpose);
        }

        String nextPage = "/reservations";
        if (!result.isSuccess()) {
            nextPage = "/resources/details?id=" + resourceId;
        }
        redirect(request, response, nextPage, result, "Your request was sent. It is waiting for approval.");
    }

    private void cancel(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Result result = db.execute("sp_Reservations_ChangeStatus",
                "UserId", currentUserId(request),
                "ReservationId", Convert.toInt(request, "reservationId"),
                "NewStatusId", ReservationStatus.CANCELLED.getId());
        redirect(request, response, "/reservations", result, "The reservation was cancelled.");
    }
}
