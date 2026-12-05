
<%@ page language="java" contentType="text/html; charset=UTF-8"     pageEncoding="ISO-8859-1"%>
<%@ page import="ppp.ppp.ppp.report.ConstRpt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
String httpRoot = System.getProperty("com.sw-builder.sync.app.http-root");
String rptDir = System.getProperty("com.sw-builder.sync.app.report.dir");
%>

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

<c:url value="do" var="previousURL">
  <c:param name="op" value="RptListList" />
  <c:param name="opSub" value="previousPage" />
</c:url>
<c:url value="do" var="nextURL">
  <c:param name="op" value="RptListList" />
  <c:param name="opSub" value="nextPage" />
</c:url>

<section class="section">
  <h2 class="section-header">Report List</h2>
  <div class="pojo-section-body">

    <p>
      <label style="color: green; width: 100%; text-align: left;">${msg}</label>
    </p>

    <p><strong>${pageInfo}</strong></p>

    <table class="pojo_tablestyle mobile-stack">
      <thead>
        <tr>
          <th>Report Name</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${rptListing}" var="item">
          <tr>
            <c:url value="do" var="deleteURL">
              <c:param name="op" value="RptListDelete" />
              <c:param name="id" value="${item.id}" />
            </c:url>

            <td><strong>${item.rptName}</strong></td>
            <td>
              <button class="btn" type="button" onclick='goDownloadReport("${item.rptName}");'>Download</button>
              <c:if test="${!empty admin}">
                <a href='<c:out value="${deleteURL}" />' class="btn">Delete</a>
              </c:if>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="list-actions" style="margin-top:1.25rem; text-align:center;">
      <c:if test="${!empty previousFlag}">
        <a href='<c:out value="${previousURL}" />' class="btn">Prev</a>
      </c:if>
      <c:if test="${!empty nextFlag}">
        <a href='<c:out value="${nextURL}" />' class="btn">Next</a>
      </c:if>
    </div>

    <form id="formDownloadReport" action="do" method="POST">
      <input type='hidden' id="opDownloadReport" name='op' value="FileDownload">
      <input type='hidden' id="opFileName" name='FileName' value="">
      <input type="hidden" id="opFilePath" name='FilePath' value="" />
    </form>

  </div>
</section>

<script>
  function goDownloadReport(rptName) {
    var filePath = "<%= rptDir %>" + rptName;
    $('#opFileName').val(rptName);
    $('#opFilePath').val(filePath);
    $('#formDownloadReport').submit();
  }
</script>
