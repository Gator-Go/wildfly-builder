<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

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
  min-height: 100px;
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
}
</style>

<div class='pojo-section'>
<div class='pojo-section-header'>DDDDD Search Form</div>
<div class='pojo-section-body'>
<div align="left">

    <c:set var="yyyyy" value="${yyyyy}"/>
    <c:set var="yyyyy2" value="${yyyyy2}"/>
    <form id="idYyyyySearch" name="YyyyySearch" action="do" method="POST">

        <p>
            <label style="color: red;width: 100%;text-align: left;">${errorMessage}</label> 
        </p>

        <input type='hidden' id="opYyyyySearch" name='op' value="${opAction}">
        <input type='hidden' name='id' value="0">
        <input type='hidden' name='deviceId' value="0">
        <input type='hidden' name='yyyyyId' value="0">
        <input type='hidden' name='lastUpdate' value="${yyyyy.lastUpdate}">

        <table class="pojo_tablestyle">

            <tr>
               <th width="20%"></th>
               <th width="30%"></th>
               <th width="20%"></th>
               <th width="30%"></th>
            </tr>

___JSP_SEARCH_STRING___
___JSP_SEARCH_ENUM___
___JSP_SEARCH_TAG___
___JSP_SEARCH_CLOB___
___JSP_SEARCH_INTEGER___
___JSP_SEARCH_LONG___
___JSP_SEARCH_DOUBLE___
___JSP_SEARCH_BOOLEAN___
___JSP_SEARCH_BIG_DECIMAL___
___JSP_SEARCH_MONEY___
___JSP_SEARCH_LOC___
___JSP_SEARCH_CURRENT_LOC___
___JSP_SEARCH_DATE___
___JSP_SEARCH_DATE_TIME___
___JSP_SRCH_ONE2MANY_CHILD___
___JSP_SRCH_ONE2MANY_CHILD_ALERT___

          <c:if test="${!empty admin}">
            <tr>
              <td style="text-align: right;"><label for="deleteFlag">Delete Flag:</label></td>
              <c:if test="${yyyyy.deleteFlag.booleanValue() == true}">
                <td><input type="checkbox" id=deleteFlag name="deleteFlag" value="true" checked />
              </c:if>
              <c:if test="${(empty yyyyy.deleteFlag) || (yyyyy.deleteFlag.booleanValue() == false)}">
                <td><input type="checkbox" id=deleteFlag name="deleteFlag" value="true" />
              </c:if>
              </td>
            </tr>
          </c:if>

        </table>
        <p>
            <button class='btn' id="search" type="button" onclick='goYyyyySearch("${opAction}");'>Search</button>
            &nbsp;&nbsp;&nbsp;
            <button class='btn' id="back" type="button" onclick='goYyyyySearch("${opBack}");'>Back</button>
        </p>

    </form>

</div>

<script>
  function goYyyyySearch(op)
  {
    $('#opYyyyySearch').val(op);
    $('#idYyyyySearch').submit();
  }

  function goDatePicker(y, fmt)
  {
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
</div>
