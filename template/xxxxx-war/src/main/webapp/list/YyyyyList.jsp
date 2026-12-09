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
/* Play overlay centered on video thumbnails */
table.pojo_tablestyle a.video-thumb {
  position: relative !important;
  display: inline-block !important;
  max-width: 200px;
  line-height: 0;
}
table.pojo_tablestyle a.video-thumb img,
table.pojo_tablestyle img.video-thumb-img {
  display: block !important;
  max-width: 200px !important;
  max-height: 150px !important;
  height: auto !important;
  width: auto !important;
}
table.pojo_tablestyle a.video-thumb::after {
  content: "";
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 0;
  height: 0;
  border-style: solid;
  border-width: 20px 0 20px 34px;
  border-color: transparent transparent transparent rgba(255,255,255,0.92);
  filter: drop-shadow(0 2px 4px rgba(0,0,0,0.6));
  pointer-events: none;
  z-index: 3;
}
table.pojo_tablestyle a:has(img.video-thumb-img) {
  position: relative !important;
  display: inline-block !important;
}
table.pojo_tablestyle a:has(img.video-thumb-img)::after {
  content: "";
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 0;
  height: 0;
  border-style: solid;
  border-width: 20px 0 20px 34px;
  border-color: transparent transparent transparent rgba(255,255,255,0.92);
  filter: drop-shadow(0 2px 4px rgba(0,0,0,0.6));
  pointer-events: none;
  z-index: 3;
}

/* Cap all list thumbnails / images at 200px wide */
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
  vertical-align: middle;
  padding: 0.4rem 0.6rem !important;
}

/* CLOB / long text columns get the remaining space */
table.pojo_tablestyle th.list-clob,
table.pojo_tablestyle td.list-clob {
  width: auto !important;
  min-width: 280px;
  max-width: none;
  white-space: normal;
  word-break: break-word;
  overflow-wrap: anywhere;
}
table.pojo_tablestyle td.list-clob strong,
table.pojo_tablestyle td.list-clob {
  font-size: 15px;
  line-height: 1.45;
}

/* Action column: only as wide as the buttons, stacked vertically */
table.pojo_tablestyle th:last-child,
table.pojo_tablestyle td:last-child {
  width: 1% !important;
  white-space: nowrap !important;
  text-align: center;
  vertical-align: middle;
  padding-left: 0.5rem;
  padding-right: 0.5rem;
}
table.pojo_tablestyle td:last-child .btn,
table.pojo_tablestyle td:last-child a.btn {
  display: block !important;
  margin: 0.25rem auto !important;
  width: 100%;
  min-width: 72px;
  box-sizing: border-box;
  text-align: center;
}

/* Mobile card layout — force thumbnails visible and CLOB inside the card */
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
    max-width: 100% !important;
    margin: 0 0 1.25rem 0 !important;
    border: 1px solid #e2e8f0 !important;
    border-radius: 8px !important;
    background: #ffffff !important;
    padding: 0.75rem !important;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08) !important;
    box-sizing: border-box !important;
    overflow: hidden !important;
  }
  table.mobile-stack td {
    display: block !important;
    width: 100% !important;
    max-width: 100% !important;
    border: none !important;
    padding: 0.5rem 0.25rem !important;
    text-align: left !important;
    border-bottom: 1px dashed #e2e8f0 !important;
    word-break: break-word !important;
    overflow-wrap: anywhere !important;
    white-space: normal !important;
    overflow: hidden !important;
    box-sizing: border-box !important;
  }
  table.mobile-stack td:last-child {
    border-bottom: none !important;
    padding-top: 0.75rem !important;
  }
  /* Force every image to show */
  table.mobile-stack td img {
    max-width: 100% !important;
    max-height: 200px !important;
    width: auto !important;
    height: auto !important;
    min-height: 40px !important;
    display: block !important;
    margin: 0.5rem auto !important;
    visibility: visible !important;
    opacity: 1 !important;
    position: static !important;
  }
  table.mobile-stack td a {
    display: block !important;
    max-width: 100% !important;
  }
  /* CLOB must stay inside the card */
  table.mobile-stack td.list-clob,
  table.mobile-stack th.list-clob {
    max-width: 100% !important;
    width: 100% !important;
    white-space: normal !important;
    word-break: break-word !important;
    overflow-wrap: anywhere !important;
    overflow: hidden !important;
    box-sizing: border-box !important;
  }
  table.mobile-stack td .btn,
  table.mobile-stack td a.btn {
    display: block !important;
    width: 100% !important;
    margin: 0.3rem 0 !important;
    visibility: visible !important;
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

    <!-- Data table first -->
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

    <!-- Add / Search / paging buttons moved to the bottom -->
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
