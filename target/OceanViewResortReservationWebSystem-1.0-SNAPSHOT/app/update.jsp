<%@page import="model.Reservation"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Update Reservation</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-4">
  <h2 class="mb-1">Update Reservation</h2>
  <div class="text-muted">Load by ID → edit fields → update with validation.</div>

  <% String msg = request.getParameter("msg"); %>
  <% if (msg != null) { %>
    <div class="alert alert-success mt-3"><i class="bi bi-check-circle"></i> <%= msg %></div>
  <% } %>

  <% String err = (String) request.getAttribute("error"); %>
  <% if (err != null) { %>
    <div class="alert alert-danger mt-3"><i class="bi bi-exclamation-triangle"></i> <%= err %></div>
  <% } %>

  <div class="row g-3 mt-1">
    <div class="col-12 col-lg-5">
      <div class="card card-clean">
        <div class="card-body p-4">
          <h5 class="mb-3"><i class="bi bi-download"></i> Load Reservation</h5>
          <form method="get" action="<%=request.getContextPath()%>/updateReservation">
            <div class="input-group">
              <input class="form-control" name="id" placeholder="RES0001" required>
              <button class="btn btn-soft btn-outline-dark" type="submit">Load</button>
            </div>
          </form>
          <div class="text-muted small mt-2">Tip: Use Search page if you don’t know the ID.</div>
        </div>
      </div>
    </div>

    <div class="col-12 col-lg-7">
      <div class="card card-clean">
        <div class="card-body p-4">
          <%
            Reservation r = (Reservation) request.getAttribute("res");
          %>

          <% if (r == null) { %>
            <div class="text-muted">Load a reservation to edit.</div>
          <% } else { %>
            <h5 class="mb-3"><i class="bi bi-pencil-square"></i> Edit: <%= r.getReservationNo() %></h5>

            <form method="post" action="<%=request.getContextPath()%>/updateReservation" class="needs-validation" novalidate>
              <input type="hidden" name="id" value="<%= r.getReservationNo() %>"/>

              <div class="mb-3">
                <label class="form-label">Room Type</label>
                <select class="form-select" name="roomType" required>
                  <option <%= "Single".equals(r.getRoomType())?"selected":"" %>>Single</option>
                  <option <%= "Double".equals(r.getRoomType())?"selected":"" %>>Double</option>
                  <option <%= "Deluxe".equals(r.getRoomType())?"selected":"" %>>Deluxe</option>
                </select>
              </div>

              <div class="row">
                <div class="col-md-6 mb-3">
                  <label class="form-label">Check-in (YYYY-MM-DD)</label>
                  <input class="form-control" name="checkIn" value="<%= r.getCheckInDate() %>" required>
                  <div class="invalid-feedback">Check-in date required.</div>
                </div>
                <div class="col-md-6 mb-3">
                  <label class="form-label">Stay Days (1–60)</label>
                  <input class="form-control" name="days" required pattern="^([1-9]|[1-5][0-9]|60)$" placeholder="3">
                  <div class="invalid-feedback">Enter days 1–60.</div>
                </div>
              </div>

              <div class="mb-3">
                <label class="form-label">Phone (optional, 10 digits)</label>
                <input class="form-control" name="phone" value="<%= r.getContactNumber() %>" pattern="\\d{10}">
                <div class="invalid-feedback">Phone must be 10 digits.</div>
              </div>

              <button class="btn btn-main w-100" type="submit">
                <i class="bi bi-save"></i> Update Reservation
              </button>

              <div class="mt-3 d-flex gap-2 flex-wrap">
                <a class="btn btn-soft btn-outline-primary" href="<%=request.getContextPath()%>/meals?id=<%=r.getReservationNo()%>">
                  <i class="bi bi-cup-hot"></i> Update Meals
                </a>
                <a class="btn btn-soft btn-outline-success" href="<%=request.getContextPath()%>/bill?id=<%=r.getReservationNo()%>">
                  <i class="bi bi-receipt"></i> View Bill
                </a>
              </div>
            </form>

            <script>
              (() => {
                const forms = document.querySelectorAll('.needs-validation');
                Array.from(forms).forEach(form => {
                  form.addEventListener('submit', event => {
                    if (!form.checkValidity()) { event.preventDefault(); event.stopPropagation(); }
                    form.classList.add('was-validated');
                  }, false);
                });
              })();
            </script>
          <% } %>

        </div>
      </div>
    </div>
  </div>

  <div class="mt-3">
    <a class="muted-link" href="<%=request.getContextPath()%>/app/dashboard.jsp"><i class="bi bi-arrow-left"></i> Back</a>
  </div>
</div>

<%@include file="_footer.jspf" %>
</body>
</html>