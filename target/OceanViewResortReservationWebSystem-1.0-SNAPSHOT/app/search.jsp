<%@page import="java.util.*,model.Reservation"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Search</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-4">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2">
    <div>
      <h2 class="mb-1">Search / View</h2>
      <div class="text-muted">Search by Name/Phone or open by Reservation ID.</div>
    </div>
  </div>

  <div class="row g-3 mt-2">
    <div class="col-12 col-lg-6">
      <div class="card card-clean">
        <div class="card-body p-4">
          <h5 class="mb-3"><i class="bi bi-search"></i> Search</h5>
          <form method="get" action="<%=request.getContextPath()%>/search">
            <div class="input-group">
              <input class="form-control" name="key" placeholder="Name or phone (eg: 0771234567)">
              <button class="btn btn-main" type="submit">Search</button>
            </div>
          </form>

          <hr class="my-4">

          <h5 class="mb-3"><i class="bi bi-hash"></i> View by ID</h5>
          <form method="get" action="<%=request.getContextPath()%>/search">
            <div class="input-group">
              <input class="form-control" name="id" placeholder="RES0001">
              <button class="btn btn-soft btn-outline-dark" type="submit">View</button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <div class="col-12 col-lg-6">
      <div class="card card-clean">
        <div class="card-body p-4">
          <h5 class="mb-3"><i class="bi bi-list-ul"></i> Results</h5>

          <%
            List<Reservation> results = (List<Reservation>) request.getAttribute("results");
            Reservation one = (Reservation) request.getAttribute("one");
          %>

          <% if (results == null && one == null) { %>
            <div class="text-muted">Search to see results here.</div>
          <% } %>

          <% if (one != null) { %>
            <div class="alert alert-secondary">
              <b><%= one.getReservationNo() %></b> — <%= one.getGuestName() %><br/>
              Room: <%= one.getRoomType() %><br/>
              Dates: <%= one.getCheckInDate() %> → <%= one.getCheckOutDate() %>
              <div class="mt-2 d-flex gap-2 flex-wrap">
                <a class="btn btn-soft btn-outline-primary" href="<%=request.getContextPath()%>/meals?id=<%=one.getReservationNo()%>">
                  <i class="bi bi-cup-hot"></i> Meals
                </a>
                <a class="btn btn-soft btn-outline-success" href="<%=request.getContextPath()%>/bill?id=<%=one.getReservationNo()%>">
                  <i class="bi bi-receipt"></i> Bill
                </a>
              </div>
            </div>
          <% } %>

          <% if (results != null) { %>
            <% if (results.isEmpty()) { %>
              <div class="alert alert-warning">No matching reservations found.</div>
            <% } else { %>
              <div class="list-group">
                <% for (Reservation r : results) { %>
                  <div class="list-group-item">
                    <div class="d-flex justify-content-between flex-wrap gap-2">
                      <div>
                        <div class="fw-bold"><%= r.getReservationNo() %> — <%= r.getGuestName() %></div>
                        <div class="text-muted small">
                          <%= r.getRoomType() %> · <%= r.getCheckInDate() %> → <%= r.getCheckOutDate() %>
                        </div>
                      </div>
                      <div class="d-flex gap-2">
                        <a class="btn btn-soft btn-outline-primary" href="<%=request.getContextPath()%>/meals?id=<%=r.getReservationNo()%>">Meals</a>
                        <a class="btn btn-soft btn-outline-success" href="<%=request.getContextPath()%>/bill?id=<%=r.getReservationNo()%>">Bill</a>
                      </div>
                    </div>
                  </div>
                <% } %>
              </div>
            <% } %>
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