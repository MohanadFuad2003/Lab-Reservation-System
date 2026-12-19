<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Users"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="card">
    <table>
        <tr><th>User</th><th>University ID</th><th>Status</th><th>Role and department</th><th></th></tr>
        <c:forEach var="u" items="${users}">
            <tr>
                <td><c:out value="${u.fullName}"/><br><c:out value="${u.email}"/></td>
                <td><c:out value="${u.universityId}"/></td>
                <td><span class="badge ${u.blocked ? 'r3' : 'r2'}">${u.blocked ? 'Blocked' : 'Active'}</span></td>
                <c:if test="${u.userId == me.userId}">
                    <td>${u.role.label} - <c:out value="${u.departmentName}"/></td>
                    <td></td>
                </c:if>
                <c:if test="${u.userId != me.userId}">
                    <td>
                        <form method="post" action="${root}/system/users">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="userId" value="${u.userId}">
                            <select name="roleId">
                                <c:forEach var="r" items="${roles}">
                                    <option value="${r.id}" ${u.role == r ? 'selected' : ''}>${r.label}</option>
                                </c:forEach>
                            </select>
                            <select name="departmentId">
                                <c:forEach var="d" items="${departments}">
                                    <option value="${d.departmentId}" ${u.departmentId == d.departmentId ? 'selected' : ''}><c:out value="${d.name}"/></option>
                                </c:forEach>
                            </select>
                            <button class="btn">Save</button>
                        </form>
                    </td>
                    <td>
                        <form method="post" action="${root}/system/users">
                            <input type="hidden" name="action" value="${u.blocked ? 'unblock' : 'block'}">
                            <input type="hidden" name="userId" value="${u.userId}">
                            <button class="btn">${u.blocked ? 'Unblock' : 'Block'}</button>
                        </form>
                        <form method="post" action="${root}/system/users" onsubmit="return confirm('Delete this user?')">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="userId" value="${u.userId}">
                            <button class="btn btn-red">Delete</button>
                        </form>
                    </td>
                </c:if>
            </tr>
        </c:forEach>
    </table>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
