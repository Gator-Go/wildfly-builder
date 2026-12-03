<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %>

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

<section class="section">
  <h2 class="section-header">Log List</h2>
  <div class="pojo-section-body">

<script>
var page = 1;
var timeoutID = 0;
</script>

<div id="alertsTablePage">

<div id='MyPage' class='pojo-alerts-header'><strong>Logs Page = 1</strong></div>

<div class="list-actions" style="margin: 0.75rem 0;">
  <button class='btn' id="prev" type="button" onclick='getAlertPage(--page);'>Prev</button>
  <button class='btn' id="next" type="button" onclick='getAlertPage(++page);'>Next</button>
</div>

<div id="alertsBody" class='pojo-alerts-body'>

<table class="pojo_tablestyle mobile-stack">
<thead>
<tr>
  <th>Type</th>
  <th>ID</th>
  <th>Message</th>
  <th>Date</th>
  <th>Action</th>
</tr>
</thead>
<tbody id="alerts"></tbody>
</table>
</div>
</div>

<div id="alertsViewPage" style="display: none;">

<h3>Alert View</h3>

<button class='btn' type="button" onclick='showAlerts();'>Back</button>

<div class='pojo-alerts-body'>

<table class="pojo_tablestyle">
<tbody id="viewAlert"></tbody>
</table>
</div>
</div>

  </div>
</section>

<script>

getAlerts();

function getAlerts() {
  var alertURL = "rest/xxxxxAlerts";
  $.ajax({
    type: 'GET',
    url: alertURL,
    dataType: "json",
    xhrFields: { withCredentials: true },
    success: function(data) {
      if (data){
        var alertData = '';
        $.each(data, function(i, item) {
          alertData = alertData +
            '<tr>' +
            '<td><img border="0" src="' + getIconSrc(item.xxxxxAlertType) + '" alt="Level" /> ' + item.xxxxxAlertType + '</td>' +
            '<td>' + item.deviceId + '-' + item.xxxxxAlertId + '</td>' +
            '<td>' + formatColumn(item.xxxxxAlertSource, item.xxxxxAlertMessage, 150) + '</td>' +
            '<td>' + item.occurredAt + '</td>' +
            '<td><a onclick=\'getAlertView("' + item.id + '");\' class="btn">View</a></td>' +
            '</tr>';
        });
        
        $('#alerts').html(alertData);
      } else {
        $('#alerts').html('<p>No results returned.</p>');
      }
    }
  }).always(function () {
      timeoutID = window.setTimeout(getAlerts, 3000);
  });
}

function getAlertView(id) {
  window.clearTimeout(timeoutID);
  $("#alertsTablePage").hide();
  $("#alertsViewPage").show();

  var alertURL = "rest/xxxxxAlerts/" + id;
  $.ajax({
    type: 'GET',
    url: alertURL,
    dataType: "json",
    xhrFields: { withCredentials: true },
    success: function(data) {
      if (data){
        var alertData =
          '<tr><td style="text-align: right;"><strong>Id:</strong></td><td>' + data.id + '</td></tr>' +
          '<tr><td style="text-align: right;"><strong>Device Id:</strong></td><td>' + data.deviceId + '</td></tr>' +
          '<tr><td style="text-align: right;"><strong>Alert Id:</strong></td><td>' + data.xxxxxAlertId + '</td></tr>' +
          '<tr><td style="text-align: right;"><strong>Type:</strong></td><td>' + data.xxxxxAlertType + '</td></tr>' +
          '<tr><td style="text-align: right;"><strong>Source:</strong></td><td>' + data.xxxxxAlertSource + '</td></tr>' +
          '<tr><td style="text-align: right;"><strong>Occurred:</strong></td><td>' + data.occurredAt + '</td></tr>' +
          '<tr><td style="text-align: right;"><strong>Message:</strong></td><td>' + data.xxxxxAlertMessage + '</td></tr>';
        $('#viewAlert').html(alertData);
      } else {
        $('#viewAlert').html('<p>No results returned.</p>');
      }
    }
  });
}

function showAlerts() {
  $("#alertsTablePage").show();
  $("#alertsViewPage").hide();
  if (page == 0) page++;
  document.getElementById("MyPage").innerHTML = "Logs Page = " + page;
  if (page == 1) { getAlerts(); } else { getPage(); }
}

function getAlertPage(inPage) {
  if (page == 0) page++;
  document.getElementById("MyPage").innerHTML = "Logs Page = " + page;
  if (page == 1) { getAlerts(); } else { window.clearTimeout(timeoutID); getPage(); }
}

function getPage() {
  var alertURL = "rest/xxxxxAlertPage/page/" + page;
  $.ajax({
    type: 'GET',
    url: alertURL,
    dataType: "json",
    xhrFields: { withCredentials: true },
    success: function(data) {
      if (data){
        var alertData = '';
        $.each(data, function(i, item) {
          alertData = alertData +
            '<tr>' +
            '<td><img border="0" src="' + getIconSrc(item.alertType) + '" alt="Level" /> ' + item.alertType + '</td>' +
            '<td>' + item.deviceId + '-' + item.alertId + '</td>' +
            '<td>' + formatColumn(item.alertSource, item.alertMessage, 150) + '</td>' +
            '<td>' + item.occurredAt + '</td>' +
            '<td><a onclick=\'getAlertView("' + item.id + '");\' class="btn">View</a></td>' +
            '</tr>';
        });
        $('#alerts').html(alertData);
      } else {
        $('#alerts').html('<p>No results returned.</p>');
      }
    }
  });
}

function formatColumn(source, message, cch) {
  var remain = cch;
  var result = "";
  var t1 = source;
  var t2 = message;
  if (!t1){ t1 = t2; t2 = null; }
  if (t1 != null){
    if (t1.length > remain){ result += t1.substring(0, remain); result += " ..."; remain = 0; }
    else{ result += t1; remain -= t1.length; }
  }
  if (t2 != null && remain > 0){
    result = "<strong>" + result + "</strong>";
    result += " - ";
    if (t2.length > remain){ result += t2.substring(0, remain); result += " ..."; }
    else{ result += t2; }
  }
  if (result.length <= 0){ result = "&nbsp;"; }
  return result;
}

function getIconSrc(type) {
  var blank = "resources/gfx/icon_blank_16.png";
  if (type){ type = type.toLowerCase(); }
  var map = new Array;
  map['fatal'] = "resources/gfx/icon_alert_fatal_16.png";
  map['error'] = "resources/gfx/icon_alert_error_16.png";
  map['warn'] = "resources/gfx/icon_alert_warn_16.png";
  map['info'] = "resources/gfx/icon_alert_info_16.png";
  map['debug'] = "resources/gfx/icon_alert_debug_16.png";
  map['config'] = "resources/gfx/icon_alert_config_16.png";
  map['import'] = "resources/gfx/icon_alert_import_16.png";
  map['web'] = "resources/gfx/icon_alert_web_16.png";
  map['event'] = "resources/gfx/icon_alert_event_16.png";
  map['sync'] = "resources/gfx/icon_alert_sync_16.gif";
  if (map[type]){ return map[type]; }
  return blank;
}
</script>
