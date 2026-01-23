<%@ page import="com.example.taskmanagementee.model.User" %>
<%@ page import="com.example.taskmanagementee.model.Role" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manager dashboard</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/app.css">
</head>
<body class="app">

<%
    User currentUser = (User) session.getAttribute("user");
    String path = request.getContextPath();
    String pageTitle = "Manager dashboard";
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
            <a class="<%= request.getRequestURI().endsWith("managerPage") ? "active" : "" %>"
               href="<%=path%>/managerPage">Dashboard</a>
            <a class="<%= request.getRequestURI().endsWith("users") ? "active" : "" %>" href="<%=path%>/users">Users</a>
            <a class="<%= request.getRequestURI().endsWith("tasks") ? "active" : "" %>" href="<%=path%>/tasks">Tasks</a>
            <a href="<%=path%>/addTask">Add task</a>
            <% } else if (currentUser != null) { %>
            <a class="<%= request.getRequestURI().endsWith("userPage") ? "active" : "" %>" href="<%=path%>/userPage">Dashboard</a>
            <a class="<%= request.getRequestURI().endsWith("myTasks") ? "active" : "" %>" href="<%=path%>/myTasks">My
                tasks</a>
            <a class="<%= request.getRequestURI().endsWith("users") ? "active" : "" %>" href="<%=path%>/users">Users</a>
            <a href="<%=path%>/changeAvatar">Change photo</a>
            <% } %>
            <small style="padding:10px 12px; display:block; color:#94a3b8;">You can add logout later (servlet not
                present).</small>
        </nav>
    </aside>

    <div class="main">
        <header class="topbar">
            <div class="topbar__inner">
                <h1 class="page-title"><%= pageTitle %>
                </h1>

                <div class="user-chip" title="Signed in user">
                    <%
                        String avatarUrl = null;
                        if (currentUser != null && currentUser.getImage() != null) {
                            avatarUrl = path + "/uploads/" + currentUser.getImage();
                        }
                    %>

                    <span class="avatar" style="<%= avatarUrl != null ? "background-image:url('" + avatarUrl + "')" : "" %>"></span>

                    <div style="display:flex; flex-direction:column; line-height:1.1">
                        <strong><%= currentUser != null ? currentUser.getName() : "Guest" %>
                        </strong>
                        <span><%= currentUser != null ? String.valueOf(currentUser.getRole()) : "" %></span>
                    </div>
                </div>
            </div>
        </header>

        <main class="content">


            <div class="grid cols-2">
                <div class="card">
                    <div class="card__hd">
                        <div>
                            <div class="card__title">Users</div>
                            <div class="card__meta">View users list</div>
                        </div>
                        <a class="btn ghost" href="<%=path%>/users">Open</a>
                    </div>
                    <div class="card__bd">
                        <a class="btn primary" href="<%=path%>/users">View all users</a>
                    </div>
                </div>

                <div class="card">
                    <div class="card__hd">
                        <div>
                            <div class="card__title">Tasks</div>
                            <div class="card__meta">Manage tasks and progress</div>
                        </div>
                        <a class="btn ghost" href="<%=path%>/tasks">Open</a>
                    </div>
                    <div class="card__bd">
                        <div style="display:flex; gap:10px; flex-wrap:wrap">
                            <a class="btn primary" href="<%=path%>/addTask">+ Add task</a>
                            <a class="btn ghost" href="<%=path%>/tasks">All tasks</a>
                            <a class="btn ghost" href="<%=path%>/myTasks">My tasks</a>
                            <a class="btn btn-outline" href="<%=path%>/logout">Logout</a>
                        </div>
                    </div>
                </div>
            </div>

        </main>
    </div>
</div>

</body>
</html>

