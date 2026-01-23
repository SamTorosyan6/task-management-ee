<%@ page import="com.example.taskmanagementee.model.Task" %>
<%@ page import="com.example.taskmanagementee.model.User" %>
<%@ page import="com.example.taskmanagementee.model.Role" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>User dashboard</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/app.css">
</head>
<body class="app">

<%
  List<Task> tasks = (List<Task>) request.getAttribute("tasks");
  User currentUser = (User) request.getSession().getAttribute("user");
  String path = request.getContextPath();
  String pageTitle = "My dashboard";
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
        <a class="btn btn-outline" href="<%=path%>/logout">Logout</a>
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


<div class="grid cols-3">
  <div class="card">
    <div class="card__hd">
      <div>
        <div class="card__title">My tasks</div>
        <div class="card__meta">See tasks assigned to you</div>
      </div>
    </div>
    <div class="card__bd">
      <a class="btn primary" href="<%=path%>/myTasks">Open my tasks</a>
    </div>
  </div>

  <div class="card">
    <div class="card__hd">
      <div>
        <div class="card__title">Users</div>
        <div class="card__meta">View users list</div>
      </div>
    </div>
    <div class="card__bd">
      <a class="btn ghost" href="<%=path%>/users">Open users</a>
    </div>
  </div>

  <div class="card">
    <div class="card__hd">
      <div>
        <div class="card__title">Status guide</div>
        <div class="card__meta">Quick legend</div>
      </div>
    </div>
    <div class="card__bd">
      <div style="display:flex; gap:8px; flex-wrap:wrap">
        <span class="badge todo">TO DO</span>
        <span class="badge progress">IN PROGRESS</span>
        <span class="badge done">FINISHED</span>
      </div>
    </div>
  </div>
</div>

<div style="height:16px"></div>

<div class="card">
  <div class="card__hd">
    <div>
      <h3 class="card__title" style="margin:0">Preview</h3>
      <div class="card__meta">If tasks are passed to this page, they will appear here</div>
    </div>
    <a class="btn ghost" href="<%=path%>/myTasks">Go to my tasks</a>
  </div>
  <div class="card__bd">
    <% if (tasks == null || tasks.isEmpty()) { %>
      <div class="card__meta">No tasks list provided by servlet.</div>
    <% } else { %>
      <table class="table">
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Status</th>
          <th>Deadline</th>
        </tr>
        <% for (Task task : tasks) { %>
        <tr>
          <td class="muted"><%=task.getId()%></td>
          <td><%=task.getName()%></td>
          <td>
            <% if (task.getStatus() != null && task.getStatus().toString().equals("TO_DO")) { %>
              <span class="badge todo">TO DO</span>
            <% } else if (task.getStatus() != null && task.getStatus().toString().equals("IN_PROGRESS")) { %>
              <span class="badge progress">IN PROGRESS</span>
            <% } else { %>
              <span class="badge done"><%=task.getStatus()%></span>
            <% } %>
          </td>
          <td class="muted"><%=task.getDeadline()%></td>
        </tr>
        <% } %>
      </table>
    <% } %>
  </div>
</div>

    </main>
  </div>
</div>

</body>
</html>

