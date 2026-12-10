<%@ page language="java" contentType="text/html; charset=UTF-8"     pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
String httpRoot = System.getProperty("com.sw-builder.sync.app.http-root");
String role = (String)request.getAttribute("role");
if (role == null)
    role = "GUEST";
%>

<style>
/* Desktop image constraints */
table.pojo_tablestyle td img {
  max-width: 200px !important;
  max-height: 150px !important;
  width: auto !important;
  height: auto !important;
  object-fit: contain;
  display: inline-block;
  vertical-align: middle;
}
table.pojo_tablestyle td:has(img) {
  width: 1% !important;
  max-width: 220px !important;
  white-space: nowrap !important;
  text-align: center;
}
/* remaining styles as in cleaned version without play overlay */
</style>

<!-- full JSP content from local artifact -->
