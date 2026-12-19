<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Login"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<form class="card" method="post" action="${root}/login">
    <label>Email <input type="email" name="email" value="<c:out value='${param.email}'/>" required autofocus></label>
    <label>Password <input type="password" name="password" required></label>
    <button class="btn btn-blue">Login</button>
    <p>No account? <a href="${root}/register">Create one</a></p>
</form>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
