<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Reservation Requests"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<form class="card" method="get" action="${root}/admin/reservations">
    <div class="fields">
        <label>Status
            <select name="status">
                <option value="">All</option>
                <c:forEach var="s" items="${statuses}">
                    <option value="${s.id}" ${statusId == s.id ? 'selected' : ''}>${s.label}</option>
                </c:forEach>
            </select>
        </label>
        <label>Resource
            <select name="resourceId">
                <option value="">All</option>
                <c:forEach var="r" items="${resources}">
                    <option value="${r.resourceId}" ${resourceId == r.resourceId ? 'selected' : ''}><c:out value="${r.name}"/></option>
                </c:forEach>
            </select>
        </label>
    </div>
    <button class="btn btn-blue">Filter</button>
</form>
<c:if test="${empty reservations}">
    <div class="card">No reservations here.</div>
</c:if>
<c:if test="${not empty reservations}">
    <div class="card">
        <table>
            <tr><th>Resource</th><th>User</th><th>From</th><th>To</th><th>Purpose</th><th>Status</th><th></th></tr>
            <c:forEach var="r" items="${reservations}">
                <tr>
                    <td><c:out value="${r.resourceName}"/></td>
                    <td><c:out value="${r.userName}"/></td>
                    <td>${r.startText}</td>
                    <td>${r.endText}</td>
                    <td>${r.purpose}</td>
                    <td><span class="badge r${r.status.id}">${r.status.label}</span></td>
                    <td>
                        <c:if test="${r.pending}">
                            <form method="post" action="${root}/admin/reservations">
                                <input type="hidden" name="action" value="approve">
                                <input type="hidden" name="reservationId" value="${r.reservationId}">
                                <button class="btn btn-green">Approve</button>
                            </form>
                            <form method="post" action="${root}/admin/reservations">
                                <input type="hidden" name="action" value="reject">
                                <input type="hidden" name="reservationId" value="${r.reservationId}">
                                <input name="reason" placeholder="Rejection reason" maxlength="300" required>
                                <button class="btn btn-red">Reject</button>
                            </form>
                        </c:if>
                        <c:if test="${r.approved and r.started}">
                            <form method="post" action="${root}/admin/reservations">
                                <input type="hidden" name="action" value="complete">
                                <input type="hidden" name="reservationId" value="${r.reservationId}">
                                <button class="btn btn-green">Complete</button>
                            </form>
                        </c:if>
                        <c:if test="${r.approved}">
                            <form method="post" action="${root}/admin/reservations" onsubmit="return confirm('Cancel this reservation?')">
                                <input type="hidden" name="action" value="cancel">
                                <input type="hidden" name="reservationId" value="${r.reservationId}">
                                <button class="btn btn-red">Cancel</button>
                            </form>
                        </c:if>
                        <a class="btn" href="${root}/reservations/details?id=${r.reservationId}">Details</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</c:if>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
