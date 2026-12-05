
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %>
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
  <c:param name="op" value="AddEmailSubs" />
</c:url>

<section class="section">
  <h2 class="section-header">Email Subs List</h2>
  <div class="pojo-section-body">

    <p>
      <c:if test="${!empty msg}">
        <label style="color: green; width: 100%; text-align: left;">${msg}</label>
      </c:if>
    </p>

    <table class="pojo_tablestyle mobile-stack">
      <thead>
        <tr>
          <th>First Name</th>
          <th>Last Name</th>
          <th>Email</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${userEmails}" var="item">
          <tr>
            <c:url value="do" var="editURL">
              <c:param name="op" value="EditEmailSubs" />
              <c:param name="id" value="${item.id}" />
            </c:url>
            <c:url value="do" var="deleteURL">
              <c:param name="op" value="DeleteEmailSubs" />
              <c:param name="id" value="${item.id}" />
            </c:url>
            <c:url value="do" var="viewURL">
              <c:param name="op" value="ViewEmailSubs" />
              <c:param name="id" value="${item.id}" />
            </c:url>

            <td>${item.firstName}</td>
            <td>${item.lastName}</td>
            <td>${item.email}</td>
            <td>
              <a href='<c:out value="${viewURL}" />' class="btn">View</a>
              <a href='<c:out value="${editURL}" />' class="btn">Edit</a>
              <a href='<c:out value="${deleteURL}" />' class="btn">Delete</a>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="list-actions" style="margin-top:1.25rem; text-align:center;">
      <a href='<c:out value="${addURL}" />' class="btn">Add Email Subs</a>
    </div>

  </div>
</section>
