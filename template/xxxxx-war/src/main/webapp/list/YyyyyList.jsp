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
/* Desktop: flexible CLOB, fixed action + thumbnail, constrained short fields */
table.pojo_tablestyle {
  table-layout: auto !important;
  width: 100% !important;
}
/* Thumbnail / image columns */
table.pojo_tablestyle td:has(img),
table.pojo_tablestyle th:has(img) {
  width: 140px !important;
  max-width: 160px !important;
  min-width: 120px !important;
  white-space: nowrap !important;
  text-align: center;
  padding: 0.25rem !important;
}
table.pojo_tablestyle td img {
  max-width: 140px !important;
  max-height: 100px !important;
  width: auto !important;
  height: auto !important;
  object-fit: contain;
  display: inline-block;
  vertical-align: middle;
}
/* CLOB / long text — takes the flexible space */
table.pojo_tablestyle th.list-clob,
table.pojo_tablestyle td.list-clob {
  width: auto !important;
  min-width: 40% !important;
  max-width: none !important;
  white-space: normal;
  word-break: break-word;
  overflow-wrap: anywhere;
}
/* Fallback for lists that do not yet have the list-clob class:
   make the first non-image, non-action column flexible */
table.pojo_tablestyle:not(:has(.list-clob)) td:not(:has(img)):not(:last-child):first-of-type,
table.pojo_tablestyle:not(:has(.list-clob)) th:not(:has(img)):not(:last-child):first-of-type {
  width: auto !important;
  min-width: 40% !important;
  max-width: none !important;
  white-space: normal;
  word-break: break-word;
  overflow-wrap: anywhere;
}
/* Other short columns (dates, names, etc.) */
table.pojo_tablestyle td:not(:has(img)):not(.list-clob):not(:last-child),
table.pojo_tablestyle th:not(:has(img)):not(.list-clob):not(:last-child) {
  max-width: 140px !important;
  white-space: nowrap !important;
  overflow: hidden;
  text-overflow: ellipsis;
}
/* Action column — always last, narrow, stacked */
table.pojo_tablestyle th:last-child,
table.pojo_tablestyle td:last-child {
  width: 85px !important;
  max-width: 85px !important;
  min-width: 85px !important;
  white-space: normal !important;
  text-align: center !important;
  vertical-align: middle;
  padding: 0.25rem !important;
}
table.pojo_tablestyle td:last-child .btn,
table.pojo_tablestyle td:last-child a.btn {
  display: block !important;
  margin: 0.2rem auto !important;
  width: 70px !important;
  max-width: 70px !important;
  padding: 0.25rem 0.4rem !important;
  font-size: 0.8rem;
  box-sizing: border-box;
}

/* Mobile — absolute force */
@media (max-width: 768px) {
  table.pojo_tablestyle.mobile-stack,
  table.mobile-stack {
    display: block !important;
    width: 100% !important;
  }
  table.pojo_tablestyle.mobile-stack tr,
  table.mobile-stack tr {
    display: flex !important;
    flex-direction: column !important;
    width: 100% !important;
    max-width: 100% !important;
    overflow: hidden !important;
    box-sizing: border-box !important;
  }
  table.pojo_tablestyle.mobile-stack td,
  table.mobile-stack td {
    display: block !important;
    width: 100% !important;
    max-width: 100% !important;
    overflow: hidden !important;
    white-space: normal !important;
    word-break: break-word !important;
    box-sizing: border-box !important;
  }
  table.pojo_tablestyle.mobile-stack td img,
  table.mobile-stack td img,
  table.pojo_tablestyle.mobile-stack td a img {
    display: block !important;
    visibility: visible !important;
    opacity: 1 !important;
    max-width: 100% !important;
    max-height: 200px !important;
    width: auto !important;
    height: auto !important;
    min-height: 60px !important;
    margin: 0.5rem auto !important;
    position: static !important;
  }
  table.pojo_tablestyle.mobile-stack td.list-clob,
  table.mobile-stack td.list-clob {
    max-width: 100% !important;
    width: 100% !important;
    white-space: normal !important;
    word-break: break-word !important;
    overflow-wrap: anywhere !important;
    overflow: hidden !important;
  }
  table.pojo_tablestyle.mobile-stack td .btn,
  table.pojo_tablestyle.mobile-stack td a.btn,
  table.mobile-stack td .btn,
  table.mobile-stack td a.btn {
    display: block !important;
    visibility: visible !important;
    width: 100% !important;
    margin: 0.4rem 0 !important;
    min-height: 40px !important;
  }
}
</style>

<c:if test="${ role != 'GUEST' }">
  <c:url value="do" var="addURL">
    <c:param name="op"   value="YyyyyAdd" />
  </c:url>
</c:if>

<c:url value="do" var="searchURL">
  <c:param name="op"   value="YyyyySearch" />
</c:url>
<c:url value="do" var="previousURL">
  <c:param name="op" value="YyyyyList" />
  <c:param name="opSub" value="previousPage" />
</c:url>
<c:url value="do" var="nextURL">
  <c:param name="op" value="YyyyyList" />
  <c:param name="opSub" value="nextPage" />
</c:url>

<section class="section">
  <h2 class="section-header">List DDDDD</h2>
  <div class="pojo-section-body">

    <p>
       <label style="color: green;width: 100%;text-align: left;">${msg}</label> 
    </p>

    <p><strong>${pageInfo}</strong></p>

    <table class="pojo_tablestyle mobile-stack">
      <thead>
        <tr>
___JSP_LIST_HEADING___
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${yyyyys}" var="item">
          <tr>
            <c:url value="do" var="viewURL">
               <c:param name="op"   value="YyyyyView" />
               <c:param name="id"   value="${item.id}" />
            </c:url>
            <c:if test="${ role != 'GUEST' }">
              <c:url value="do" var="editURL">
                <c:param name="op"   value="YyyyyEdit" />
                <c:param name="id"   value="${item.id}" />
              </c:url>
              <c:url value="do" var="deleteURL">
                <c:param name="op"   value="YyyyyDelete" />
                <c:param name="id"   value="${item.id}" />
              </c:url>
            </c:if>

___JSP_LIST_URL_ONE2MANY_PARENT___
___JSP_LIST_URL_ONE2MANY_PARENT_ALERT___
___JSP_LIST_BODY___
            <td>
              <a href='<c:out value="${viewURL}" />' class="btn">View</a>
              <c:if test="${ role != 'GUEST' }">
                <a href='<c:out value="${editURL}" />' class="btn">Edit</a>
                <c:if test="${!empty admin}">
                  <a href='<c:out value="${deleteURL}" />' class="btn">Delete</a>
                </c:if>
              </c:if>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="list-actions" style="margin-top:1.25rem; text-align:center;">
      <c:if test="${ role != 'GUEST' }">
        <a href='<c:out value="${addURL}" />' class="btn">Add DDDDD</a>
      </c:if>
      <a href='<c:out value="${searchURL}" />' class="btn">Search DDDDD</a>
      <c:if test="${!empty previousFlag}">
        <a href='<c:out value="${previousURL}" />' class="btn">Prev</a>
      </c:if>
      <c:if test="${!empty nextFlag}">
        <a href='<c:out value="${nextURL}" />' class="btn">Next</a>
      </c:if>
    </div>

  </div>
</section>
