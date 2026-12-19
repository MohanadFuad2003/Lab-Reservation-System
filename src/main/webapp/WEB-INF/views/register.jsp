<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Create account"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<form class="card" method="post" action="${root}/register">
    <label>Full name <input name="fullName" value="<c:out value='${param.fullName}'/>" maxlength="100" required></label>
    <label>University email <input type="email" name="email" value="<c:out value='${param.email}'/>" maxlength="150" required></label>
    <label>University ID <input name="universityId" value="<c:out value='${param.universityId}'/>" maxlength="20" required></label>
    <label>Faculty
        <select name="facultyId" id="facultySelect" required>
            <option value="">Choose...</option>
            <c:forEach var="f" items="${faculties}">
                <option value="${f.facultyId}" ${f.facultyId == facultyId ? 'selected' : ''}><c:out value="${f.name}"/></option>
            </c:forEach>
        </select>
    </label>
    <label>Department
        <select name="departmentId" id="departmentSelect" required>
            <option value="">Choose...</option>
            <c:forEach var="d" items="${departments}">
                <option value="${d.departmentId}" data-faculty="${d.facultyId}" ${d.departmentId == departmentId ? 'selected' : ''}><c:out value="${d.name}"/></option>
            </c:forEach>
        </select>
    </label>
    <label>Password (6 characters or more) <input type="password" name="password" minlength="6" required></label>
    <label>Confirm password <input type="password" name="confirmPassword" minlength="6" required></label>
    <button class="btn btn-blue">Create account</button>
    <p>Already have an account? <a href="${root}/login">Login</a></p>
</form>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
