<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Bill</title>
  <%@include file="_layoutTop.jspf" %>
</head>
<body>
<%@include file="_navbar.jspf" %>

<div class="container py-4">
  <h2 class="mb-1">Bill</h2>
  <div class="text-muted">Generate bill and save to file (server storage).</div>

  <% String msg = request.getParameter("msg"); %>
  <% if (msg != null) { %><div class="alert alert-success mt-3"><i class="bi bi-check-circle"></i> <%= msg %></div><% } %>

  <div class="row g-3 mt-1">
    <div class="col-12 col-lg-5">
      <div class="card card-clean">
        <div class="card-body p-4">
          <h5 class="mb-3"><i class="bi bi-receipt"></i> Load Bill</h5>
          <form method="get" action="<%=request.getContextPath()%>/bill">
            <div class="input-group">
              <input class="form-control" name="id" placeholder="RES0001" required>
              <button class="btn btn-main" type="submit">Show</button>
            </div>
          </form>
          <div class="text-muted small mt-2">After showing, you can save the bill to a text file.</div>
        </div>
      </div>
    </div>

    <div class="col-12 col-lg-7">
      <div class="card card-clean">
        <div class="card-body p-4">
          <%
            String bill = (String) request.getAttribute("bill");
            String id = (String) request.getAttribute("id");
          %>

          <% if (bill == null) { %>
            <div class="text-muted">Enter a Reservation ID to view bill.</div>
          <% } else { %>
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
              <h5 class="mb-0">Bill for <%= id %></h5>
              <form method="post" action="<%=request.getContextPath()%>/bill" class="m-0">
                <input type="hidden" name="id" value="<%= id %>">
                <button class="btn btn-soft btn-outline-dark" type="submit">
                  <i class="bi bi-file-earmark-arrow-down"></i> Save Bill
                </button>
              </form>
            </div>

            <pre class="p-3 bg-light border rounded-4" style="white-space:pre-wrap;"><%= bill %></pre>

            <div class="mt-2 d-flex gap-2 flex-wrap">
              <a class="btn btn-soft btn-outline-primary" href="<%=request.getContextPath()%>/meals?id=<%=id%>">
                <i class="bi bi-cup-hot"></i> Update Meals
              </a>
              <a class="btn btn-soft btn-outline-dark" href="<%=request.getContextPath()%>/app/search.jsp">
                <i class="bi bi-search"></i> Search Another
              </a>
            </div>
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