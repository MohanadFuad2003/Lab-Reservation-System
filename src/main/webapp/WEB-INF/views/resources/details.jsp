<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${resource.name}"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="columns">
    <div class="card">
        <c:if test="${resource.hasImage}">
            <img class="photo" src="${root}/resources/image?id=${resource.resourceId}" alt="">
        </c:if>
        <p><c:out value="${resource.description}"/></p>
        <table class="info">
            <tr><th>Type</th><td>${resource.type.label}</td></tr>
            <tr><th>Status</th><td><span class="badge s${resource.currentStatus.id}">${resource.currentStatus.label}</span></td></tr>
            <tr><th>Category</th><td><c:out value="${resource.categoryName}" default="-"/></td></tr>
            <tr><th>Faculty</th><td><c:out value="${resource.facultyName}"/></td></tr>
            <tr><th>Department</th><td><c:out value="${resource.departmentName}"/></td></tr>
            <tr><th>Location</th><td><c:out value="${resource.location}"/></td></tr>
            <tr><th>Capacity</th><td><c:out value="${resource.capacity}" default="-"/></td></tr>
            <tr><th>Operating hours</th><td>${resource.openTime} - ${resource.closeTime}</td></tr>
            <c:forEach var="field" items="${resource.specificFields}">
                <tr><th>${field.key}</th><td><c:out value="${field.value}" default="-"/></td></tr>
            </c:forEach>
        </table>
    </div>
    <div>
        <c:if test="${me.reserver}">
            <form class="card" method="post" action="${root}/reservations">
                <h2>Reserve this resource</h2>
                <input type="hidden" name="resourceId" value="${resource.resourceId}">
                <label>Date <input type="date" name="date" required></label>
                <label>Start time <input type="time" name="startTime" required></label>
                <label>End time <input type="time" name="endTime" required></label>
                <label>Purpose
                    <select name="purpose">
                        <c:forEach var="p" items="${me.purposes}"><option>${p}</option></c:forEach>
                    </select>
                </label>
                <button class="btn btn-blue">Send request</button>
            </form>
        </c:if>
        <div class="card">
            <h2>Busy times</h2>
            <c:if test="${empty schedule}"><p>No reservations yet. The resource is free.</p></c:if>
            <table>
                <c:forEach var="s" items="${schedule}">
                    <tr><td>${s.startText} &rarr; ${s.endText}</td><td><span class="badge ${s.title}">${s.title}</span></td></tr>
                </c:forEach>
            </table>
        </div>
    </div>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
