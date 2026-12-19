<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Maintenance"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<form class="card" method="post" action="${root}/admin/maintenance">
    <h2>Schedule maintenance</h2>
    <div class="fields">
        <label>Resource
            <select name="resourceId" required>
                <c:forEach var="r" items="${resources}">
                    <option value="${r.resourceId}"><c:out value="${r.name}"/></option>
                </c:forEach>
            </select>
        </label>
        <label>Start date <input type="date" name="startDate" required></label>
        <label>Start time <input type="time" name="startTime" required></label>
        <label>End date <input type="date" name="endDate" required></label>
        <label>End time <input type="time" name="endTime" required></label>
        <label>Reason <input name="reason" maxlength="300" required></label>
    </div>
    <button class="btn btn-blue">Schedule</button>
</form>
<c:if test="${empty maintenanceList}">
    <div class="card">No maintenance is scheduled.</div>
</c:if>
<c:if test="${not empty maintenanceList}">
    <div class="card">
        <table>
            <tr><th>Resource</th><th>From</th><th>To</th><th>Reason</th><th></th></tr>
            <c:forEach var="m" items="${maintenanceList}">
                <tr>
                    <td><c:out value="${m.resourceName}"/></td>
                    <td>${m.startText}</td>
                    <td>${m.endText}</td>
                    <td><c:out value="${m.reason}"/></td>
                    <td>
                        <c:if test="${not m.finished}">
                            <form method="post" action="${root}/admin/maintenance" onsubmit="return confirm('Cancel this maintenance?')">
                                <input type="hidden" name="action" value="cancel">
                                <input type="hidden" name="maintenanceId" value="${m.maintenanceId}">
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
