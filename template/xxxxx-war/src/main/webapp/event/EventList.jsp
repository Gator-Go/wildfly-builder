
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
/* Force mobile card layout for admin event list */
@media (max-width: 768px) {
  table.mobile-stack {
    display: block !important;
    width: 100% !important;
  }
  table.mobile-stack thead {
    display: none !important;
  }
  table.mobile-stack tbody {
    display: block !important;
    width: 100% !important;
  }
  table.mobile-stack tr {
    display: flex !important;
    flex-direction: column !important;
    width: 100% !important;
    margin: 0 0 1.25rem 0 !important;
    border: 1px solid #e2e8f0 !important;
    border-radius: 8px !important;
    background: #ffffff !important;
    padding: 0.75rem !important;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08) !important;
  }
  table.mobile-stack td {
    display: block !important;
    width: 100% !important;
    border: none !important;
    padding: 0.5rem 0.25rem !important;
    text-align: left !important;
    border-bottom: 1px dashed #e2e8f0 !important;
    word-break: break-word !important;
    overflow-wrap: anywhere !important;
  }
  table.mobile-stack td:last-child {
    border-bottom: none !important;
    padding-top: 0.75rem !important;
  }
}
</style>

<c:url value="do" var="addURL">
  <c:param name="op" value="AddEvent" />
</c:url>
<c:url value="do" var="previousURL">
  <c:param name="op" value="AdminEvents" />
  <c:param name="subop" value="previousPage" />
</c:url>
<c:url value="do" var="nextURL">
  <c:param name="op" value="AdminEvents" />
  <c:param name="subop" value="nextPage" />
</c:url>

<section class="section">
  <h2 class="section-header">Event List</h2>
  <div class="pojo-section-body">

    <p>
      <c:if test="${!empty msg}">
        <label style="color: green; width: 100%; text-align: left;">${msg}</label>
      </c:if>
    </p>

    <p><strong>${pageInfo}</strong></p>

    <table class="pojo_tablestyle mobile-stack">
      <thead>
        <tr>
          <th>Sched</th>
          <th>Name</th>
          <th>Description</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${adminEvents}" var="item">
          <tr>
            <c:url value="do" var="editURL">
              <c:param name="op" value="EditEvent" />
              <c:param name="id" value="${item.id}" />
            </c:url>
            <c:url value="do" var="deleteURL">
              <c:param name="op" value="DeleteEvent" />
              <c:param name="id" value="${item.id}" />
            </c:url>
            <c:url value="do" var="fireURL">
              <c:param name="op" value="FireEvent" />
              <c:param name="id" value="${item.id}" />
            </c:url>
            <c:url value="do" var="scheduleURL">
              <c:param name="op" value="ScheduleEvent" />
              <c:param name="id" value="${item.id}" />
            </c:url>

            <td>
              <c:if test="${!empty item.enabledFlag}">
                <img border="0" src="resources/gfx/icon_alert_debug_16.png" alt="Scheduled" />
              </c:if>
            </td>
            <td>${item.name}</td>
            <td>${item.description}</td>
            <td>
              <a href='<c:out value="${editURL}" />' class="btn">Edit</a>
              <a href='<c:out value="${deleteURL}" />' class="btn">Delete</a>
              <a href='<c:out value="${fireURL}" />' class="btn">Fire</a>
              <a href='<c:out value="${scheduleURL}" />' class="btn">Schedule</a>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="list-actions" style="margin-top:1.25rem; text-align:center;">
      <a href='<c:out value="${addURL}" />' class="btn">Add Event</a>
      <c:if test="${!empty previousFlag}">
        <a href='<c:out value="${previousURL}" />' class="btn">Prev</a>
      </c:if>
      <c:if test="${!empty nextFlag}">
        <a href='<c:out value="${nextURL}" />' class="btn">Next</a>
      </c:if>
    </div>

  </div>
</section>
