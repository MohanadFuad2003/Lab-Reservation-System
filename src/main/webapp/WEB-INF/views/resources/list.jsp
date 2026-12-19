<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Resources"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<form class="card" method="get" action="${root}/resources">
    <div class="fields">
        <label>Name <input name="name" value="<c:out value='${param.name}'/>"></label>
        <label>Type
            <select name="type">
                <option value="">All</option>
                <c:forEach var="t" items="${types}">
                    <option value="${t.id}" ${selectedType == t ? 'selected' : ''}>${t.label}</option>
                </c:forEach>
            </select>
        </label>
        <label>Faculty
            <select name="facultyId" id="facultySelect">
                <option value="">All</option>
                <c:forEach var="f" items="${faculties}">
                    <option value="${f.facultyId}" ${facultyId == f.facultyId ? 'selected' : ''}><c:out value="${f.name}"/></option>
                </c:forEach>
            </select>
        </label>
        <label>Department
            <select name="departmentId" id="departmentSelect">
                <option value="">All</option>
                <c:forEach var="d" items="${departments}">
                    <option value="${d.departmentId}" data-faculty="${d.facultyId}" ${departmentId == d.departmentId ? 'selected' : ''}><c:out value="${d.name}"/></option>
                </c:forEach>
            </select>
        </label>
        <label>Location <input name="location" value="<c:out value='${param.location}'/>"></label>
        <label>Availability
            <select name="status">
                <option value="">All</option>
                <c:forEach var="s" items="${statuses}">
                    <option value="${s.id}" ${selectedStatus == s ? 'selected' : ''}>${s.label}</option>
                </c:forEach>
            </select>
        </label>
        <label>Min capacity <input type="number" min="1" name="minCapacity" value="<c:out value='${param.minCapacity}'/>"></label>
        <label>Specifications <input name="specification" value="<c:out value='${param.specification}'/>"></label>
        <label>Free on date <input type="date" name="date" value="<c:out value='${param.date}'/>"></label>
        <label>From <input type="time" name="startTime" value="<c:out value='${param.startTime}'/>"></label>
        <label>To <input type="time" name="endTime" value="<c:out value='${param.endTime}'/>"></label>
    </div>
    <button class="btn btn-blue">Search</button>
    <a class="btn" href="${root}/resources">Clear</a>
    <span class="note">${resources.size()} resource(s) found</span>
</form>

<c:if test="${empty resources}">
    <div class="card">No resources found.</div>
</c:if>
<div class="cards">
    <c:forEach var="r" items="${resources}">
        <a class="card resource" href="${root}/resources/details?id=${r.resourceId}">
            <c:if test="${r.hasImage}">
                <img src="${root}/resources/image?id=${r.resourceId}" alt="">
            </c:if>
            <div class="type t${r.type.id}">${r.type.label}</div>
            <h3><c:out value="${r.name}"/></h3>
            <p><c:out value="${r.location}"/> - <c:out value="${r.departmentName}"/></p>
            <p>${r.openTime} - ${r.closeTime}<c:if test="${not empty r.capacity}">, ${r.capacity} seats</c:if></p>
            <span class="badge s${r.currentStatus.id}">${r.currentStatus.label}</span>
        </a>
    </c:forEach>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
