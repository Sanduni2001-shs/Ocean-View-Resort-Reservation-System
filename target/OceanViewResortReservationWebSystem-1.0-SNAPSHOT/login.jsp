<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login - Ocean View Resort</title>

<%@include file="app/_layoutTop.jspf" %>

</head>
<body>

<!-- ===== TOP BAR ===== -->
<div class="topbar">
  <div class="container d-flex justify-content-between align-items-center">
    <div style="font-size:18px;">
      <i class="bi bi-building"></i> Ocean View Resort
    </div>
    <div class="pill">Web Reservation System</div>
  </div>
</div>


<!-- ===== LOGIN SECTION ===== -->
<div class="container py-5 login-area">
  <div class="row justify-content-center">
    <div class="col-12 col-md-7 col-lg-5">

      <div class="card card-clean">
        <div class="card-body p-4 p-md-5">

          <h2 class="mb-1">Welcome Back</h2>
          <p class="text-muted mb-4">Login to continue.</p>

          <% String err = (String) request.getAttribute("error"); %>
          <% if (err != null) { %>
          <div class="alert alert-danger">
            <i class="bi bi-exclamation-triangle"></i> <%= err %>
          </div>
          <% } %>

          <form method="post" action="<%= request.getContextPath() %>/login">

            <div class="mb-3">
              <label class="form-label">Username</label>
              <input class="form-control" name="username" required placeholder="admin">
            </div>

            <div class="mb-3">
              <label class="form-label">Password</label>
              <input class="form-control" type="password" name="password" required placeholder="1234">
            </div>

            <button class="btn btn-main w-100" type="submit">
              <i class="bi bi-box-arrow-in-right"></i> Login
            </button>

          </form>

        </div>
      </div>

      <div class="text-center mt-3 text-white">
        © Ocean View Resort
      </div>

    </div>
  </div>
</div>


<%@include file="app/_footer.jspf" %>

</body>
</html>