<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Add Reservation</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-5">
  <div class="row justify-content-center">
    <div class="col-12 col-md-9 col-lg-6">
      <div class="card card-clean">
        <div class="card-body p-4 p-md-5">
          <h2 class="mb-1">Add New Reservation</h2>
          <p class="text-muted mb-4">Auto ID, auto check-out (days), availability checking.</p>

          <% String err = (String) request.getAttribute("error"); %>
          <% if (err != null) { %>
            <div class="alert alert-danger"><i class="bi bi-exclamation-triangle"></i> <%= err %></div>
          <% } %>

          <form method="post" action="<%=request.getContextPath()%>/addReservation" class="needs-validation" novalidate>
            <div class="mb-3">
              <label class="form-label">Reservation ID</label>
              <input class="form-control" name="resId" value="<%= request.getAttribute("nextId") %>" readonly />
            </div>

            <div class="mb-3">
              <label class="form-label">Guest Name</label>
              <input class="form-control" name="name" required placeholder="Eg: Manodya Kalhara">
              <div class="invalid-feedback">Guest name is required.</div>
            </div>

            <div class="mb-3">
              <label class="form-label">Address</label>
              <input class="form-control" name="address" required placeholder="Eg: Panadura, Sri Lanka">
              <div class="invalid-feedback">Address is required.</div>
            </div>

            <div class="mb-3">
              <label class="form-label">Phone (10 digits)</label>
              <input class="form-control" name="phone" type="tel" inputmode="numeric" maxlength="10" placeholder="0771234567" required>
              <div class="invalid-feedback">Enter a valid 10 digit phone number.</div>
            </div>

            <div class="mb-3">
              <label class="form-label">Room Type</label>
              <select class="form-select" name="roomType" required>
                <option value="Single">Single</option>
                <option value="Double">Double</option>
                <option value="Deluxe">Deluxe</option>
              </select>
            </div>

            <div class="row">
              <div class="col-md-6 mb-3">
                <label class="form-label">Check-in (YYYY-MM-DD)</label>
                <input class="form-control" name="checkIn" required placeholder="2026-02-27">
                <div class="invalid-feedback">Enter check-in date (YYYY-MM-DD).</div>
              </div>
              <div class="col-md-6 mb-3">
                <label class="form-label">Stay Days (1–60)</label>
                <input class="form-control" name="days" required pattern="^([1-9]|[1-5][0-9]|60)$" placeholder="3">
                <div class="invalid-feedback">Enter days between 1 and 60.</div>
              </div>
            </div>

            <button class="btn btn-main w-100" type="submit">
              <i class="bi bi-save"></i> Save Reservation
            </button>

            <div class="mt-3 text-center">
              <a class="muted-link" href="<%=request.getContextPath()%>/app/dashboard.jsp">Back to Dashboard</a>
            </div>
          </form>

          <script>
            (() => {
              const forms = document.querySelectorAll('.needs-validation');
              Array.from(forms).forEach(form => {
                form.addEventListener('submit', event => {
                  if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                  }
                  form.classList.add('was-validated');
                }, false);
              });
            })();
          </script>

        </div>
      </div>
    </div>
  </div>
</div>

<%@include file="_footer.jspf" %>
</body>
</html>