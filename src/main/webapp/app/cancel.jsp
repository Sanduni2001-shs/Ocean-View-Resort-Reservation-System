<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Cancel Reservation</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-5">
  <div class="row justify-content-center">
    <div class="col-12 col-md-8 col-lg-5">
      <div class="card card-clean">
        <div class="card-body p-4 p-md-5">
          <h2 class="mb-1">Cancel Reservation</h2>
          <p class="text-muted mb-4">Enter a Reservation ID to cancel (cannot undo).</p>

          <% String msg = request.getParameter("msg"); %>
          <% if (msg != null) { %>
            <div class="alert alert-success"><i class="bi bi-check-circle"></i> Cancel request processed.</div>
          <% } %>

          <form method="post" action="<%=request.getContextPath()%>/cancelReservation"
                onsubmit="return confirm('Are you sure you want to cancel this reservation?');">
            <div class="mb-3">
              <label class="form-label">Reservation ID</label>
              <input class="form-control" name="id" placeholder="RES0001" required>
            </div>

            <button class="btn btn-soft btn-outline-danger w-100" type="submit">
              <i class="bi bi-x-circle"></i> Cancel Reservation
            </button>
          </form>

          <div class="mt-3 text-center">
            <a class="muted-link" href="<%=request.getContextPath()%>/app/dashboard.jsp">Back</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<%@include file="_footer.jspf" %>
</body>
</html>