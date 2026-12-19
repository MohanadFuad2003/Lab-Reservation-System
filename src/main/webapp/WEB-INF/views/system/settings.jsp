<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="System Settings"/>
<%@ include file="/WEB-INF/views/layout/header.jspf" %>
<c:forEach var="s" items="${settings}">
    <form class="card" method="post" action="${root}/system/settings">
        <h2><c:out value="${s.description}"/></h2>
        <input type="hidden" name="key" value="${s.settingKey}">
        <input type="number" min="1" name="value" value="${s.settingValue}" required>
        <button class="btn btn-blue">Save</button>
    </form>
</c:forEach>
<%@ include file="/WEB-INF/views/layout/footer.jspf" %>
