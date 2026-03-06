<%@page import="model.Reservation"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Meals</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-4">
  <h2 class="mb-1">Meals / Update Meals</h2>
  <div class="text-muted">Meals are calculated per day per person.</div>

  <% String msg = request.getParameter("msg"); %>
  <% if (msg != null) { %><div class="alert alert-success mt-3"><i class="bi bi-check-circle"></i> <%= msg %></div><% } %>
  <% String err = (String) request.getAttribute("error"); %>
  <% if (err != null) { %><div class="alert alert-danger mt-3"><i class="bi bi-exclamation-triangle"></i> <%= err %></div><% } %>

  <div class="row g-3 mt-1">
    <div class="col-12 col-lg-5">
      <div class="card card-clean">
        <div class="card-body p-4">
          <h5 class="mb-3"><i class="bi bi-download"></i> Load Reservation</h5>
          <form method="get" action="<%=request.getContextPath()%>/meals">
            <div class="input-group">
              <input class="form-control" name="id" placeholder="RES0001" required>
              <button class="btn btn-soft btn-outline-dark" type="submit">Load</button>
            </div>
          </form>
          <div class="text-muted small mt-2">After loading, select meals and save.</div>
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
            <div class="text-muted">Load a reservation to set meals.</div>
          <% } else { %>
            <h5 class="mb-3">
              <i class="bi bi-cup-hot"></i> Meals for: <%= r.getReservationNo() %> — <%= r.getGuestName() %>
            </h5>

            <form method="post" action="<%=request.getContextPath()%>/meals" class="needs-validation" novalidate>
              <input type="hidden" name="id" value="<%= r.getReservationNo() %>">

              <div class="mb-3">
                <label class="form-label">Persons for meals</label>
                <input class="form-control" name="persons"
                       value="<%= (r.getMealPersons()<=0?1:r.getMealPersons()) %>"
                       required pattern="^([1-9]|1[0-9]|20)$">
                <div class="invalid-feedback">Enter persons 1–20.</div>
              </div>

              <div class="row g-2">
                <div class="col-12 col-md-4">
                  <div class="p-3 border rounded-4 bg-light">
                    <label class="form-check">
                      <input class="form-check-input" type="checkbox" name="breakfast" <%= (r.getBreakfastSelected()==1?"checked":"") %>>
                      <span class="form-check-label fw-semibold">Breakfast</span>
                    </label>
                    <div class="text-muted small mt-1">Per person/day</div>
                  </div>
                </div>

                <div class="col-12 col-md-4">
                  <div class="p-3 border rounded-4 bg-light">
                    <label class="form-check">
                      <input class="form-check-input" type="checkbox" name="lunch" <%= (r.getLunchSelected()==1?"checked":"") %>>
                      <span class="form-check-label fw-semibold">Lunch</span>
                    </label>
                    <div class="text-muted small mt-1">Per person/day</div>
                  </div>
                </div>

                <div class="col-12 col-md-4">
                  <div class="p-3 border rounded-4 bg-light">
                    <label class="form-check">
                      <input class="form-check-input" type="checkbox" name="dinner" <%= (r.getDinnerSelected()==1?"checked":"") %>>
                      <span class="form-check-label fw-semibold">Dinner</span>
                    </label>
                    <div class="text-muted small mt-1">Per person/day</div>
                  </div>
                </div>
              </div>

              <button class="btn btn-main w-100 mt-3" type="submit">
                <i class="bi bi-save"></i> Save Meals
              </button>

              <div class="mt-3">
                <a class="btn btn-soft btn-outline-success w-100" href="<%=request.getContextPath()%>/bill?id=<%=r.getReservationNo()%>">
                  <i class="bi bi-receipt"></i> View Updated Bill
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