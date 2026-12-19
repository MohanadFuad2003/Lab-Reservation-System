<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Reservation #${reservation.reservationId}"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="columns">
    <div class="card">
        <h2><c:out value="${reservation.resourceName}"/></h2>
        <table class="info">
            <tr><th>Status</th><td><span class="badge r${reservation.status.id}">${reservation.status.label}</span></td></tr>
            <tr><th>Location</th><td><c:out value="${reservation.location}"/></td></tr>
            <tr><th>User</th><td><c:out value="${reservation.userName}"/> (<c:out value="${reservation.userEmail}"/>)</td></tr>
            <tr><th>From</th><td>${reservation.startText}</td></tr>
            <tr><th>To</th><td>${reservation.endText}</td></tr>
            <tr><th>Requested on</th><td>${reservation.createdText}</td></tr>
            <tr><th>Purpose</th><td>${reservation.purpose}</td></tr>
            <c:if test="${not empty reservation.rejectionReason}">
                <tr><th>Rejection reason</th><td><c:out value="${reservation.rejectionReason}"/></td></tr>
            </c:if>
        </table>
    </div>
    <div class="card">
        <h2>Approval history</h2>
        <table>
            <c:forEach var="h" items="${history}">
                <tr>
                    <td>${h.changedText}<br><c:out value="${h.changedByName}"/></td>
                    <td>
                        <c:if test="${not empty h.oldStatus}"><span class="badge r${h.oldStatus.id}">${h.oldStatus.label}</span> &rarr;</c:if>
                        <span class="badge r${h.newStatus.id}">${h.newStatus.label}</span>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
