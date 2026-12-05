<%@ page import="ppp.ppp.ppp.report.ConstRpt"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
@media (max-width: 768px) {
  table.mobile-stack { display: block !important; width: 100% !important; }
  table.mobile-stack thead { display: none !important; }
  table.mobile-stack tbody { display: block !important; width: 100% !important; }
  table.mobile-stack tr {
    display: flex !important; flex-direction: column !important; width: 100% !important;
    margin: 0 0 1.25rem 0 !important; border: 1px solid #e2e8f0 !important;
    border-radius: 8px !important; background: #ffffff !important; padding: 0.75rem !important;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08) !important;
  }
  table.mobile-stack td {
    display: block !important; width: 100% !important; border: none !important;
    padding: 0.5rem 0.25rem !important; text-align: left !important;
    border-bottom: 1px dashed #e2e8f0 !important; word-break: break-word !important;
  }
  table.mobile-stack td:last-child { border-bottom: none !important; padding-top: 0.75rem !important; }
}
</style>

<c:url value="do" var="addURL">
  <c:param name="<%= ConstRpt.OP %>" value="<%= ConstRpt.OP_ADMIN_RPT_ADD %>" />
</c:url>

<section class="section">
  <h2 class="section-header">Admin Report List</h2>
  <div class="pojo-section-body">

    <p>
      <c:if test="${!empty msg}">
        <label style="color: green; width: 100%; text-align: left;">${msg}</label>
      </c:if>
    </p>

    <table class="pojo_tablestyle mobile-stack">
      <thead>
        <tr>
          <th>Name</th>
          <th>Description</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${reports}" var="item">
          <tr>
            <c:url value="do" var="ViewURL">
              <c:param name="<%= ConstRpt.OP %>" value="<%= ConstRpt.OP_ADMIN_RPT_VIEW %>" />
              <c:param name="<%= ConstRpt.ID %>" value="${item.id}" />
            </c:url>
            <c:url value="do" var="EditURL">
              <c:param name="<%= ConstRpt.OP %>" value="<%= ConstRpt.OP_ADMIN_RPT_EDIT %>" />
              <c:param name="<%= ConstRpt.ID %>" value="${item.id}" />
            </c:url>
            <c:url value="do" var="DeleteURL">
              <c:param name="<%= ConstRpt.OP %>" value="<%= ConstRpt.OP_ADMIN_RPT_DELETE %>" />
              <c:param name="<%= ConstRpt.ID %>" value="${item.id}" />
            </c:url>

            <td>${item.reportName}</td>
            <td>${item.reportDesc}</td>
            <td>
              <a href='<c:out value="${ViewURL}" />' class="btn">View</a>
              <a href='<c:out value="${EditURL}" />' class="btn">Edit</a>
              <a href='<c:out value="${DeleteURL}" />' class="btn">Delete</a>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="list-actions" style="margin-top:1.25rem; text-align:center;">
      <a href='<c:out value="${addURL}" />' class="btn">Add Report</a>
    </div>

  </div>
</section>
