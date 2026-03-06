<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Help</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-4">
  <div class="card card-clean">
    <div class="card-body p-4 p-md-5">
      <h2 class="mb-1">Help & Features</h2>
      <p class="text-muted mb-4">What this system can do (good for your report).</p>

      <div class="row g-3">
        <div class="col-12 col-md-6">
          <div class="p-3 bg-light border rounded-4 h-100">
            <div class="fw-bold"><i class="bi bi-shield-lock"></i> Secure Login</div>
            <div class="text-muted">Session-based login protects all /app pages.</div>
          </div>
        </div>

        <div class="col-12 col-md-6">
          <div class="p-3 bg-light border rounded-4 h-100">
            <div class="fw-bold"><i class="bi bi-hash"></i> Auto Reservation ID</div>
            <div class="text-muted">Automatically generates IDs like RES0001.</div>
          </div>
        </div>

        <div class="col-12 col-md-6">
          <div class="p-3 bg-light border rounded-4 h-100">
            <div class="fw-bold"><i class="bi bi-calendar-check"></i> Date Automation</div>
            <div class="text-muted">Check-out calculated using stay days (no manual errors).</div>
          </div>
        </div>

        <div class="col-12 col-md-6">
          <div class="p-3 bg-light border rounded-4 h-100">
            <div class="fw-bold"><i class="bi bi-check2-circle"></i> Room Availability</div>
            <div class="text-muted">Prevents overbooking using date overlap checks.</div>
          </div>
        </div>

        <div class="col-12 col-md-6">
          <div class="p-3 bg-light border rounded-4 h-100">
            <div class="fw-bold"><i class="bi bi-cup-hot"></i> Meal Plans (Advanced)</div>
            <div class="text-muted">Breakfast/Lunch/Dinner per day per person, editable later.</div>
          </div>
        </div>

        <div class="col-12 col-md-6">
          <div class="p-3 bg-light border rounded-4 h-100">
            <div class="fw-bold"><i class="bi bi-receipt"></i> Billing</div>
            <div class="text-muted">Room + Meals + Grand Total, and save bill as text file.</div>
          </div>
        </div>
      </div>

      <div class="mt-4">
        <a class="btn btn-main" href="<%=request.getContextPath()%>/app/dashboard.jsp">
          <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
      </div>
    </div>
  </div>
</div>

<%@include file="_footer.jspf" %>
</body>
</html>