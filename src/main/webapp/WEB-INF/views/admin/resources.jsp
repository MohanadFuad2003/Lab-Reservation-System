<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Manage Resources"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="card">
    <h2>Add a new resource</h2>
    <c:forEach var="t" items="${types}">
        <a class="btn" href="${root}/admin/resources/form?type=${t.id}">+ ${t.label}</a>
    </c:forEach>
</div>
<c:if test="${empty resources}">
    <div class="card">No resources yet. Choose a type above to add the first one.</div>
</c:if>
<c:if test="${not empty resources}">
    <div class="card">
        <table>
            <tr><th>Resource</th><th>Type</th><th>Department</th><th>Status</th><th>Change status</th><th></th></tr>
            <c:forEach var="r" items="${resources}">
                <tr>
                    <td><c:out value="${r.name}"/></td>
                    <td>${r.type.label}</td>
                    <td><c:out value="${r.departmentName}"/></td>
                    <td><span class="badge s${r.currentStatus.id}">${r.currentStatus.label}</span></td>
                    <td>
                        <form method="post" action="${root}/admin/resources">
                            <input type="hidden" name="action" value="status">
                            <input type="hidden" name="resourceId" value="${r.resourceId}">
                            <select name="status">
                                <c:forEach var="s" items="${statuses}">
                                    <option value="${s.id}" ${r.status == s ? 'selected' : ''}>${s.label}</option>
                                </c:forEach>
                            </select>
                            <button class="btn">Set</button>
                        </form>
                    </td>
                    <td>
                        <a class="btn" href="${root}/admin/resources/form?id=${r.resourceId}">Edit</a>
                        <a class="btn" href="${root}/admin/reservations?resourceId=${r.resourceId}">History</a>
                        <form method="post" action="${root}/admin/resources" onsubmit="return confirm('Delete this resource?')">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="resourceId" value="${r.resourceId}">
                            <button class="btn btn-red">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</c:if>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
