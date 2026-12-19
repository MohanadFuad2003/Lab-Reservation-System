<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Faculties, Departments and Categories"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="columns">
    <div class="card">
        <h2>Faculties</h2>
        <form class="inline" method="post" action="${root}/system/lookups">
            <input type="hidden" name="kind" value="faculty">
            <input name="name" placeholder="New faculty" maxlength="100" required>
            <button class="btn btn-blue">Add</button>
        </form>
        <c:forEach var="f" items="${faculties}">
            <form class="inline" method="post" action="${root}/system/lookups">
                <input type="hidden" name="kind" value="faculty">
                <input type="hidden" name="id" value="${f.facultyId}">
                <input name="name" value="<c:out value='${f.name}'/>" maxlength="100" required>
                <button class="btn">Save</button>
                <button class="btn btn-red" name="action" value="delete">Delete</button>
            </form>
        </c:forEach>
    </div>
    <div class="card">
        <h2>Departments</h2>
        <form class="inline" method="post" action="${root}/system/lookups">
            <input type="hidden" name="kind" value="department">
            <select name="facultyId">
                <c:forEach var="f" items="${faculties}">
                    <option value="${f.facultyId}"><c:out value="${f.name}"/></option>
                </c:forEach>
            </select>
            <input name="name" placeholder="New department" maxlength="100" required>
            <button class="btn btn-blue">Add</button>
        </form>
        <c:forEach var="d" items="${departments}">
            <form class="inline" method="post" action="${root}/system/lookups">
                <input type="hidden" name="kind" value="department">
                <input type="hidden" name="id" value="${d.departmentId}">
                <input type="hidden" name="facultyId" value="${d.facultyId}">
                <input name="name" value="<c:out value='${d.name}'/>" maxlength="100" title="<c:out value='${d.facultyName}'/>" required>
                <button class="btn">Save</button>
                <button class="btn btn-red" name="action" value="delete">Delete</button>
            </form>
        </c:forEach>
    </div>
    <div class="card">
        <h2>Resource categories</h2>
        <form class="inline" method="post" action="${root}/system/lookups">
            <input type="hidden" name="kind" value="category">
            <input name="name" placeholder="New category" maxlength="100" required>
            <button class="btn btn-blue">Add</button>
        </form>
        <c:forEach var="k" items="${categories}">
            <form class="inline" method="post" action="${root}/system/lookups">
                <input type="hidden" name="kind" value="category">
                <input type="hidden" name="id" value="${k.categoryId}">
                <input name="name" value="<c:out value='${k.name}'/>" maxlength="100" required>
                <button class="btn">Save</button>
                <button class="btn btn-red" name="action" value="delete">Delete</button>
            </form>
        </c:forEach>
        <c:if test="${empty categories}"><p>No categories yet.</p></c:if>
    </div>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
