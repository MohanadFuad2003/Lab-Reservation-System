<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="My Reservations"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<c:if test="${empty reservations}">
    <div class="card">You have no reservations yet. <a href="${root}/resources">Find a resource</a></div>
</c:if>
<c:if test="${not empty reservations}">
    <div class="card">
        <table>
            <tr><th>Resource</th><th>From</th><th>To</th><th>Purpose</th><th>Status</th><th></th></tr>
            <c:forEach var="r" items="${reservations}">
                <tr>
                    <td><c:out value="${r.resourceName}"/></td>
                    <td>${r.startText}</td>
                    <td>${r.endText}</td>
                    <td>${r.purpose}</td>
                    <td><span class="badge r${r.status.id}">${r.status.label}</span></td>
                    <td>
                        <a class="btn" href="${root}/reservations/details?id=${r.reservationId}">Details</a>
                        <c:if test="${(r.pending or r.approved) and not r.started}">
                            <form method="post" action="${root}/reservations" onsubmit="return confirm('Cancel this reservation?')">
                                <input type="hidden" name="action" value="cancel">
                                <input type="hidden" name="reservationId" value="${r.reservationId}">
                                <button class="btn btn-red">Cancel</button>
                            </form>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</c:if>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
