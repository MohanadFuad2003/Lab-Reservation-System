<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="My Profile"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="columns">
    <div class="card">
        <h2>Account</h2>
        <table class="info">
            <tr><th>Email</th><td><c:out value="${me.email}"/></td></tr>
            <tr><th>University ID</th><td><c:out value="${me.universityId}"/></td></tr>
            <tr><th>Faculty</th><td><c:out value="${me.facultyName}"/></td></tr>
            <tr><th>Department</th><td><c:out value="${me.departmentName}"/></td></tr>
            <tr><th>Role</th><td>${me.role.label}</td></tr>
        </table>
    </div>
    <form class="card" method="post" action="${root}/profile">
        <h2>Edit my information</h2>
        <label>Full name <input name="fullName" value="<c:out value='${me.fullName}'/>" maxlength="100" required></label>
        <button class="btn btn-blue">Save</button>
    </form>
    <form class="card" method="post" action="${root}/profile">
        <h2>Change password</h2>
        <input type="hidden" name="action" value="password">
        <label>Current password <input type="password" name="oldPassword" required></label>
        <label>New password <input type="password" name="newPassword" minlength="6" required></label>
        <label>Confirm new password <input type="password" name="confirmPassword" minlength="6" required></label>
        <button class="btn btn-blue">Change password</button>
    </form>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
