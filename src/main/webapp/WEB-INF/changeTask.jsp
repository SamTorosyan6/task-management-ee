<%@ page import="com.example.taskmanagementee.model.Task" %>
<%@ page import="com.example.taskmanagementee.model.User" %>
<%@ page import="com.example.taskmanagementee.model.Role" %>
<%@ page import="com.example.taskmanagementee.model.Status" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Change task</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/app.css">
</head>
<body class="app">

<%
  Task task = (Task) request.getAttribute("task");
  List<User> users = (List<User>) request.getAttribute("users");
  User currentUser = (User) request.getSession().getAttribute("user");
  String path = request.getContextPath();
  String pageTitle = "Change task #" + (task != null ? task.getId() : "");

  String deadlineValue = "";
  if (task != null && task.getDeadline() != null) {
    deadlineValue = task.getDeadline().format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
  }
%>

<div class="app-shell">
  <aside class="sidebar">
    <div class="brand">
      <span class="brand__dot"></span>
      <div>
        <div class="brand__title">Task Manager</div>
        <div class="brand__sub">Bitrix-style UI</div>
      </div>
    </div>

    <nav class="nav">
      <% if (currentUser != null && currentUser.getRole() == Role.ADMIN) { %>
        <a class="<%= request.getRequestURI().endsWith("adminPage") ? "active" : "" %>" href="<%=path%>/adminPage">Dashboard</a>
        <a class="<%= request.getRequestURI().endsWith("users") ? "active" : "" %>" href="<%=path%>/users">Users</a>
        <a class="<%= request.getRequestURI().endsWith("tasks") ? "active" : "" %>" href="<%=path%>/tasks">Tasks</a>
        <a href="<%=path%>/addUser">Add user</a>
        <a href="<%=path%>/addTask">Add task</a>
      <% } else if (currentUser != null && currentUser.getRole() == Role.MANAGER) { %>
        <a class="<%= request.getRequestURI().endsWith("managerPage") ? "active" : "" %>" href="<%=path%>/managerPage">Dashboard</a>
        <a class="<%= request.getRequestURI().endsWith("users") ? "active" : "" %>" href="<%=path%>/users">Users</a>
        <a class="<%= request.getRequestURI().endsWith("tasks") ? "active" : "" %>" href="<%=path%>/tasks">Tasks</a>
        <a href="<%=path%>/addTask">Add task</a>
      <% } else if (currentUser != null) { %>
        <a class="<%= request.getRequestURI().endsWith("userPage") ? "active" : "" %>" href="<%=path%>/userPage">Dashboard</a>
        <a class="<%= request.getRequestURI().endsWith("myTasks") ? "active" : "" %>" href="<%=path%>/myTasks">My tasks</a>
        <a class="<%= request.getRequestURI().endsWith("users") ? "active" : "" %>" href="<%=path%>/users">Users</a>
        <a href="<%=path%>/changeAvatar">Change photo</a>

        <% } %>
      <small style="padding:10px 12px; display:block; color:#94a3b8;">You can add logout later (servlet not present).</small>
    </nav>
  </aside>

  <div class="main">
    <header class="topbar">
      <div class="topbar__inner">
        <h1 class="page-title"><%= pageTitle %></h1>

        <div class="user-chip" title="Signed in user">
            <%
                String avatarUrl = null;
                if (currentUser != null && currentUser.getImage() != null) {
                    avatarUrl = path + "/uploads/" + currentUser.getImage();
                }
            %>

            <span class="avatar" style="<%= avatarUrl != null ? "background-image:url('" + avatarUrl + "')" : "" %>"></span>

            <div style="display:flex; flex-direction:column; line-height:1.1">
            <strong><%= currentUser != null ? currentUser.getName() : "Guest" %></strong>
            <span><%= currentUser != null ? String.valueOf(currentUser.getRole()) : "" %></span>
          </div>
        </div>
      </div>
    </header>

    <main class="content">


<div class="card">
  <div class="card__hd">
    <div>
      <h3 class="card__title" style="margin:0">Change task</h3>
      <div class="card__meta">Edit task fields based on your role</div>
    </div>
    <a class="btn ghost" href="<%=path%>/myTasks">Back</a>
  </div>

  <div class="card__bd">
    <form class="form" action="<%=path%>/changeTask" method="POST">
      <input type="hidden" name="id" value="<%=task.getId()%>">

      <div class="field">
        <label>Name</label>
        <% if (currentUser.getRole() == Role.ADMIN || currentUser.getRole() == Role.MANAGER) { %>
          <input type="text" name="name" value="<%=task.getName()%>" required>
        <% } else { %>
          <input type="text" name="name" value="<%=task.getName()%>" readonly>
        <% } %>
      </div>

      <div class="field">
        <label>Description</label>
        <% if (currentUser.getRole() == Role.ADMIN || currentUser.getRole() == Role.MANAGER) { %>
          <input type="text" name="description" value="<%=task.getDescription()%>" required>
        <% } else { %>
          <input type="text" name="description" value="<%=task.getDescription()%>" readonly>
        <% } %>
      </div>

      <% if (currentUser.getRole() == Role.ADMIN || currentUser.getRole() == Role.MANAGER) { %>
        <div class="field">
          <label>User</label>
          <select name="user_id" required>
            <% for (User u : users) { %>
              <option value="<%= u.getId() %>" <%= (task.getUser() != null && u.getId() == task.getUser().getId()) ? "selected" : "" %>>
                <%= u.getName() %> <%= u.getSurname() %>
              </option>
            <% } %>
          </select>
        </div>
      <% } else { %>
        <input type="hidden" name="user_id" value="<%= task.getUser() != null ? task.getUser().getId() : 0 %>">
      <% } %>

      <div class="grid cols-2">
        <div class="field">
          <label>Status</label>
          <select name="status" required>
            <option value="TO_DO" <%= task.getStatus() == Status.TO_DO ? "selected" : "" %>>TO DO</option>
            <option value="IN_PROGRESS" <%= task.getStatus() == Status.IN_PROGRESS ? "selected" : "" %>>IN PROGRESS</option>
            <option value="FINISHED" <%= task.getStatus() == Status.FINISHED ? "selected" : "" %>>FINISHED</option>
          </select>
        </div>

        <div class="field">
          <label>Deadline</label>
          <% if (currentUser.getRole() == Role.ADMIN || currentUser.getRole() == Role.MANAGER) { %>
            <input type="datetime-local" name="deadline" value="<%= deadlineValue %>" required>
          <% } else { %>
            <input type="datetime-local" value="<%= deadlineValue %>" readonly>
            <input type="hidden" name="deadline" value="<%= deadlineValue %>">
          <% } %>
        </div>
      </div>

      <div style="display:flex; gap:10px; margin-top:6px">
        <button class="btn primary" type="submit">Save changes</button>
        <a class="btn ghost" href="<%=path%>/myTasks">Cancel</a>
      </div>
    </form>
  </div>
</div>

    </main>
  </div>
</div>

</body>
</html>

