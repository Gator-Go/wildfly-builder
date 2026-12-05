<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
String httpRoot = System.getProperty("com.sw-builder.sync.app.http-root");
%>

<style>
/* Labels stand out from data */
table.pojo_tablestyle td label {
  font-weight: bold;
  color: #f97316;
  letter-spacing: 0.02em;
}

/* Keep all form controls inside the card */
table.pojo_tablestyle td input,
table.pojo_tablestyle td select,
table.pojo_tablestyle td textarea {
  max-width: 100% !important;
  width: 100% !important;
  box-sizing: border-box;
  word-break: break-word;
  overflow-wrap: anywhere;
}

table.pojo_tablestyle td textarea {
  min-height: 120px;
  resize: vertical;
}

/* Hide the empty header row */
table.pojo_tablestyle tr:first-child {
  display: none !important;
}

/* Mobile stacked card */
@media (max-width: 768px) {
  table.pojo_tablestyle {
    display: block !important;
    width: 100% !important;
    border: 1px solid #e2e8f0;
    border-radius: 8px;
    background: #ffffff;
    padding: 0.75rem;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
    margin-bottom: 1rem;
    overflow: hidden;
  }
  table.pojo_tablestyle tr:not(:first-child) {
    display: block !important;
    width: 100% !important;
    margin: 0;
    padding: 0;
    border: none;
    background: transparent;
  }
  table.pojo_tablestyle td {
    display: block !important;
    width: 100% !important;
    text-align: left !important;
    padding: 0.4rem 0.25rem !important;
    border: none !important;
    border-bottom: 1px dashed #e2e8f0 !important;
    overflow: hidden;
  }
  table.pojo_tablestyle td:last-child {
    border-bottom: none !important;
  }
  table.pojo_tablestyle td label {
    display: block;
    margin-bottom: 0.2rem;
  }
  table.pojo_tablestyle td img {
    max-width: 100% !important;
    height: auto !important;
  }
}
</style>

<section class="section">
  <h2 class="section-header">DDDDD Edit Form</h2>
  <div class="pojo-section-body">
    <c:set var="yyyyy" value="${yyyyy}"/>
    <form id="idYyyyyEdit" name="Yyyyy" action="do" method="POST">
      <p>
        <label style="color: #b91c1c; width: 100%; text-align: left;">${errorMessage}</label>
      </p>

      <input type='hidden' id="opYyyyyEdit" name='op' value="${opAction}">
      <input type='hidden' name='id' value="${yyyyy.id}">
      <input type='hidden' name='deviceId' value="${yyyyy.deviceId}">
      <input type='hidden' name='yyyyyId' value="${yyyyy.yyyyyId}">
      <input type='hidden' name='lastUpdate' value="${yyyyy.lastUpdate}">
      <input type='hidden' name='deleteFlag' value="${yyyyy.deleteFlag}">
      <input type='hidden' name='mode' value="${mode}">

      <table class="pojo_tablestyle">
        <tr>
          <th width="10%"></th>
          <th width="23%"></th>
          <th width="10%"></th>
          <th width="23%"></th>
          <th width="10%"></th>
          <th width="23%"></th>
        </tr>
___JSP_EDIT_STRING___
___JSP_EDIT_ENUM___
___JSP_EDIT_TAG___
___JSP_EDIT_INTEGER___
___JSP_EDIT_LONG___
___JSP_EDIT_DOUBLE___
___JSP_EDIT_BOOLEAN___
___JSP_EDIT_BIG_DECIMAL___
___JSP_EDIT_MONEY___
___JSP_EDIT_DATE___
___JSP_EDIT_DATE_TIME___
___JSP_ADD_ONE2MANY_CHILD___
___JSP_ADD_ONE2MANY_CHILD_ALERT___
___JSP_TR_FINALLY_3___
___JSP_EDIT_LOC___
___JSP_EDIT_CURRENT_LOC___
___JSP_EDIT_CLOB___
___JSP_EDIT_CAMERA___
___JSP_EDIT_VIDEO___
___JSP_EDIT_THUMBNAIL___
___JSP_EDIT_POST___
      </table>

___JSP_EDIT_PIC_THUMBNAIL___
___JSP_EDIT_THUMB_VIDEO___
___JSP_EDIT_THUMB_CAMERA___
___JSP_EDIT_THUMB_POST___

      <p>
        <button class="btn" id="edit" type="button" onclick='goYyyyyEdit("${opAction}");'>Edit</button>
        <button class="btn" id="back" type="button" onclick='goYyyyyEdit("${opBack}");'>Back</button>
      </p>
    </form>

    <script>
      function goYyyyyEdit(op) {
        $('#opYyyyyEdit').val(op);
        $('#idYyyyyEdit').submit();
      }
      function goYyyyyUpload(op, type) {
        $('#opYyyyyEdit').val(op);
        $('#postType').val(type);
        $('#idYyyyyEdit').submit();
      }
      function goDatePicker(y, fmt) {
        $(y).datepicker({dateFormat:fmt});
        $(y).focus();
      }

      // Truncate long select option texts so pick lists stay readable
      $(function() {
        $('select option').each(function() {
          var text = $(this).text();
          if (text.length > 60) {
            $(this).text(text.substring(0, 57) + '...');
          }
        });
      });
    </script>
  </div>
</section>
