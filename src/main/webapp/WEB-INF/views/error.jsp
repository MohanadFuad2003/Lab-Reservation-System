<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="code" value="${requestScope['jakarta.servlet.error.status_code']}"/>
<c:set var="pageTitle" value="Something went wrong"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<div class="card">
    <c:if test="${code == 403}"><p>You are not allowed to open this page.</p></c:if>
    <c:if test="${code == 404}"><p>The page or the item was not found.</p></c:if>
    <c:if test="${code != 403 and code != 404}"><p>An unexpected error happened. Please try again later.</p></c:if>
    <a class="btn btn-blue" href="${root}/home">Back to home</a>
</div>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
