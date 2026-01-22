<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sign in</title>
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
        <h2 class="card__title" style="margin:0">Sign in</h2>
        <div class="card__meta">Use your email and password</div>
      </div>
      <a class="btn ghost" href="<%=path%>/">Home</a>
    </div>

    <div class="card__bd">
      <form class="form" action="<%=path%>/login" method="POST">
        <div class="field">
          <label>Email</label>
          <input type="email" name="email" placeholder="e.g. user@gmail.com" required autofocus>
        </div>

        <div class="field">
          <label>Password</label>
          <input type="password" name="password" placeholder="••••••••" required>
        </div>

        <div style="display:flex; gap:10px; align-items:center; margin-top:6px">
          <button class="btn primary" type="submit">Sign In</button>
          <a class="btn ghost" href="<%=path%>/register">Create account</a>
        </div>
      </form>

      <% if (request.getParameter("error") != null) { %>
        <div class="alert" style="margin-top:14px">Invalid email or password.</div>
      <% } %>
    </div>
  </div>
</div>

</body>
</html>
