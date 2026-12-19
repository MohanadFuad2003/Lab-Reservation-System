<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${resource.resourceId == 0 ? 'New' : 'Edit'} ${resource.type.label}"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<form class="card" method="post" enctype="multipart/form-data" action="${root}/admin/resources/form">
    <input type="hidden" name="resourceId" value="${resource.resourceId}">
    <input type="hidden" name="type" value="${resource.type.id}">

    <h2>General information</h2>
    <div class="fields">
        <label>Name <input name="name" value="<c:out value='${resource.name}'/>" maxlength="100" required></label>
        <label>Location <input name="location" value="<c:out value='${resource.location}'/>" maxlength="150" required></label>
        <label>Category
            <select name="categoryId">
                <option value="">None</option>
                <c:forEach var="k" items="${categories}">
                    <option value="${k.categoryId}" ${k.categoryId == resource.categoryId ? 'selected' : ''}><c:out value="${k.name}"/></option>
                </c:forEach>
            </select>
        </label>
        <c:if test="${me.systemAdmin}">
            <label>Department
                <select name="departmentId">
                    <c:forEach var="d" items="${departments}">
                        <option value="${d.departmentId}" ${d.departmentId == resource.departmentId ? 'selected' : ''}><c:out value="${d.facultyName}"/> / <c:out value="${d.name}"/></option>
                    </c:forEach>
                </select>
            </label>
        </c:if>
        <label>Who can access it
            <select name="accessLevel">
                <c:forEach var="a" items="${accessLevels}">
                    <option value="${a.id}" ${a.id == resource.accessLevel ? 'selected' : ''}>${a.label}</option>
                </c:forEach>
            </select>
        </label>
        <label>Capacity (optional) <input type="number" min="1" name="capacity" value="${resource.capacity}"></label>
        <label>Open time <input type="time" name="openTime" value="${empty resource.openTime ? '08:00' : resource.openTime}" required></label>
        <label>Close time <input type="time" name="closeTime" value="${empty resource.closeTime ? '18:00' : resource.closeTime}" required></label>
        <label>Image (JPG or PNG, max 5 MB) <input type="file" name="image" accept=".jpg,.jpeg,.png"></label>
    </div>
    <label>Description <textarea name="description" rows="3" maxlength="1000"><c:out value="${resource.description}"/></textarea></label>

    <h2>${resource.type.label} information</h2>
    <div class="fields">
        <c:if test="${resource.type.id == 1}">
            <label>Laboratory number <input name="labNumber" value="<c:out value='${resource.labNumber}'/>" maxlength="30" required></label>
            <label>Laboratory supervisor <input name="supervisor" value="<c:out value='${resource.supervisor}'/>" maxlength="100" required></label>
            <label>Available workstations <input type="number" min="0" name="availableWorkstations" value="${resource.availableWorkstations}"></label>
            <label>Supported activities <input name="supportedActivities" value="<c:out value='${resource.supportedActivities}'/>" maxlength="500"></label>
        </c:if>
        <c:if test="${resource.type.id == 2}">
            <label>Computer specifications <input name="computerSpecs" value="<c:out value='${resource.computerSpecs}'/>" maxlength="500" required></label>
            <label>Installed software <input name="installedSoftware" value="<c:out value='${resource.installedSoftware}'/>" maxlength="500"></label>
            <label>Operating system <input name="operatingSystem" value="<c:out value='${resource.operatingSystem}'/>" maxlength="100" required></label>
        </c:if>
        <c:if test="${resource.type.id == 3}">
            <label>Equipment model <input name="equipmentModel" value="<c:out value='${resource.equipmentModel}'/>" maxlength="100" required></label>
            <label>Serial number <input name="serialNumber" value="<c:out value='${resource.serialNumber}'/>" maxlength="100" required></label>
            <label>Usage instructions <input name="usageInstructions" value="<c:out value='${resource.usageInstructions}'/>" maxlength="1000"></label>
            <label>Required training / authorization <input name="requiredTraining" value="<c:out value='${resource.requiredTraining}'/>" maxlength="500"></label>
        </c:if>
        <c:if test="${resource.type.id == 4}">
            <label>Room number <input name="roomNumber" value="<c:out value='${resource.roomNumber}'/>" maxlength="30" required></label>
            <label>Seating capacity <input type="number" min="1" name="seatingCapacity" value="${resource.seatingCapacity}" required></label>
            <label>Available facilities <input name="availableFacilities" value="<c:out value='${resource.availableFacilities}'/>" maxlength="500"></label>
        </c:if>
    </div>
    <button class="btn btn-blue">Save</button>
    <a class="btn" href="${root}/admin/resources">Back</a>
</form>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
