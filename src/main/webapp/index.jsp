<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Task Management</title>
</head>
<body>
<% response.sendRedirect(request.getContextPath() + "/home"); %>
<h1>Task Management</h1>

<p>
    <a href="<%=request.getContextPath()%>/login">Login</a> |
    <a href="<%=request.getContextPath()%>/register">Register</a>
</p>

</body>
</html>
