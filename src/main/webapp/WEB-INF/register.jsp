<%@ page import="com.example.taskmanagementee.model.Role" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Create account</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/app.css">
</head>
<body>
<%
  String path = request.getContextPath();
%>

<div class="auth-shell">
  <div class="card auth-card">
    <div class="card__hd">
      <div>
        <h2 class="card__title" style="margin:0">Create account</h2>
        <div class="card__meta">Default role: USER</div>
      </div>
      <a class="btn ghost" href="<%=path%>/">Home</a>
    </div>

    <div class="card__bd">
      <form class="form" action="<%=path%>/register" method="POST" enctype="multipart/form-data">
        <div class="field">
          <label>Name</label>
          <input type="text" name="name" placeholder="Your name" required autofocus>
        </div>

        <div class="field">
          <label>Surname</label>
          <input type="text" name="surname" placeholder="Your surname" required>
        </div>

        <div class="field">
          <label>Email</label>
          <input type="email" name="email" placeholder="e.g. user@gmail.com" required>
        </div>

        <input type="hidden" name="role" value="<%=Role.USER%>">

        <div class="field">
          <label>Password</label>
          <input type="password" name="password" placeholder="Create a password" required>
        </div>

          <div class="field">
              <label>Profile photo (optional)</label>
              <input type="file" name="image" accept="image/*">
          </div>

        <div style="display:flex; gap:10px; align-items:center; margin-top:6px">
          <button class="btn primary" type="submit">Register</button>
          <a class="btn ghost" href="<%=path%>/login">I already have an account</a>
        </div>
      </form>

      <% if (request.getParameter("error") != null) { %>
        <div class="alert" style="margin-top:14px">Registration failed. Try again.</div>
      <% } %>
    </div>
  </div>
</div>

</body>
</html>
