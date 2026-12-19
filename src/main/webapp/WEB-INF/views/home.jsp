<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Home"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="card welcome">
    <h2>Hello, <c:out value="${me.fullName}"/></h2>
    <p>${me.role.label} - <c:out value="${me.departmentName}"/></p>
</div>
<div class="boxes">
    <c:if test="${me.reserver}">
        <a class="box" href="${root}/reservations"><b>${dashboard.myPending}</b>Waiting for approval</a>
        <a class="box" href="${root}/reservations"><b>${dashboard.myUpcoming}</b>Approved reservations</a>
    </c:if>
    <c:if test="${me.manager}">
        <a class="box" href="${root}/admin/reservations?status=1"><b>${dashboard.managedPending}</b>Requests to review</a>
        <a class="box" href="${root}/admin/resources"><b>${dashboard.managedResources}</b>Managed resources</a>
    </c:if>
    <c:if test="${me.systemAdmin}">
        <a class="box" href="${root}/system/users"><b>${dashboard.totalUsers}</b>Users</a>
    </c:if>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
