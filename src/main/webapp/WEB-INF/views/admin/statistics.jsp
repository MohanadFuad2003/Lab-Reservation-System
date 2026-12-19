<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Statistics"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<c:if test="${empty statistics}">
    <div class="card">No resources yet.</div>
</c:if>
<c:if test="${not empty statistics}">
    <div class="card">
        <table>
            <tr><th>Resource</th><th>Total</th><th>Pending</th><th>Approved</th><th>Rejected</th><th>Cancelled</th><th>Completed</th><th>Utilization</th></tr>
            <c:forEach var="s" items="${statistics}">
                <tr>
                    <td><a href="${root}/admin/reservations?resourceId=${s.resourceId}"><c:out value="${s.resourceName}"/></a><br>${s.type.label}</td>
                    <td>${s.totalCount}</td>
                    <td>${s.pendingCount}</td>
                    <td>${s.approvedCount}</td>
                    <td>${s.rejectedCount}</td>
                    <td>${s.cancelledCount}</td>
                    <td>${s.completedCount}</td>
                    <td><span class="bar"><span style="width:${s.utilization}%"></span></span> ${s.utilization}%</td>
                </tr>
            </c:forEach>
        </table>
        <p class="note">Utilization = reserved hours in the last 30 days / operating hours in the last 30 days.</p>
    </div>
</c:if>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
