<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Dashboard</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-4">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2">
    <div>
      <h2 class="mb-1 dashboard-title">Dashboard</h2>
      <div class="dashboard-subtitle">Quick access to your reservation features.</div>
    </div>
    <a class="btn btn-main text-white" href="<%=request.getContextPath()%>/addReservation">
    <i class="bi bi-plus-circle"></i> New Reservation
</a>
  </div>

  <% String msg = request.getParameter("msg"); %>
  <% if (msg != null) { %>
    <div class="alert alert-success mt-3">
      <i class="bi bi-check-circle"></i> <%= msg %>
    </div>
  <% } %>

  <% String lastId = request.getParameter("lastId"); %>
  <% if (lastId != null) { %>
    <div class="alert alert-info mt-3">
      <b>Last Reservation:</b> <%= lastId %>
      <div class="mt-2 d-flex flex-wrap gap-2">
        <a class="btn btn-soft btn-outline-primary" href="<%=request.getContextPath()%>/meals?id=<%=lastId%>">
          <i class="bi bi-cup-hot"></i> Add Meals
        </a>
        <a class="btn btn-soft btn-outline-success" href="<%=request.getContextPath()%>/bill?id=<%=lastId%>">
          <i class="bi bi-receipt"></i> View Bill
        </a>
      </div>
    </div>
  <% } %>

  <div class="row g-3 mt-1">
    <div class="col-12 col-md-6 col-lg-4">
      <a class="text-decoration-none text-dark" href="<%=request.getContextPath()%>/addReservation">
        <div class="tile">
          <div class="d-flex gap-3">
            <div class="icon"><i class="bi bi-plus-circle"></i></div>
            <div>
              <div class="fw-bold">Add Reservation</div>
              <div class="text-muted">Auto ID, days → checkout, availability check.</div>
            </div>
          </div>
        </div>
      </a>
    </div>

    <div class="col-12 col-md-6 col-lg-4">
      <a class="text-decoration-none text-dark" href="<%=request.getContextPath()%>/app/search.jsp">
        <div class="tile">
          <div class="d-flex gap-3">
            <div class="icon"><i class="bi bi-search"></i></div>
            <div>
              <div class="fw-bold">Search / View</div>
              <div class="text-muted">Search by name/phone or view by ID.</div>
            </div>
          </div>
        </div>
      </a>
    </div>

    <div class="col-12 col-md-6 col-lg-4">
      <a class="text-decoration-none text-dark" href="<%=request.getContextPath()%>/app/update.jsp">
        <div class="tile">
          <div class="d-flex gap-3">
            <div class="icon"><i class="bi bi-pencil-square"></i></div>
            <div>
              <div class="fw-bold">Update Reservation</div>
              <div class="text-muted">Change room/dates + validate availability.</div>
            </div>
          </div>
        </div>
      </a>
    </div>

    <div class="col-12 col-md-6 col-lg-4">
      <a class="text-decoration-none text-dark" href="<%=request.getContextPath()%>/app/meals.jsp">
        <div class="tile">
          <div class="d-flex gap-3">
            <div class="icon"><i class="bi bi-cup-hot"></i></div>
            <div>
              <div class="fw-bold">Meals / Update Meals</div>
              <div class="text-muted">Meals per day per person (B/L/D).</div>
            </div>
          </div>
        </div>
      </a>
    </div>

    <div class="col-12 col-md-6 col-lg-4">
      <a class="text-decoration-none text-dark" href="<%=request.getContextPath()%>/app/bill.jsp">
        <div class="tile">
          <div class="d-flex gap-3">
            <div class="icon"><i class="bi bi-receipt"></i></div>
            <div>
              <div class="fw-bold">Bill</div>
              <div class="text-muted">Room + meals + grand total, save to file.</div>
            </div>
          </div>
        </div>
      </a>
    </div>

    <div class="col-12 col-md-6 col-lg-4">
      <a class="text-decoration-none text-dark" href="<%=request.getContextPath()%>/app/cancel.jsp">
        <div class="tile">
          <div class="d-flex gap-3">
            <div class="icon"><i class="bi bi-x-circle"></i></div>
            <div>
              <div class="fw-bold">Cancel Reservation</div>
              <div class="text-muted">Cancel safely by Reservation ID.</div>
            </div>
          </div>
        </div>
      </a>
    </div>
  </div>

  <div class="mt-4">
    <a class="muted-link" href="<%=request.getContextPath()%>/app/help.jsp"><i class="bi bi-info-circle"></i> Help & Features</a>
  </div>
</div>

<%@include file="_footer.jspf" %>
</body>
</html>