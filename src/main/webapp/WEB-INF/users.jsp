<%@ page import="com.example.taskmanagementee.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.taskmanagementee.model.Role" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/app.css">
</head>
<body class="app">

<%
    List<User> users = (List<User>) request.getAttribute("users");
    User currentUser = (User) session.getAttribute("user");
    String path = request.getContextPath();
    String pageTitle = "Users";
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

                    <span class="avatar"
                          style="<%= avatarUrl != null ? "background-image:url('" + avatarUrl + "')" : "" %>"></span>

                    <div style="display:flex; flex-direction:column; line-height:1.1">
                        <strong><%= currentUser != null ? currentUser.getName() : "Guest" %>
                        </strong>
                        <span><%= currentUser != null ? String.valueOf(currentUser.getRole()) : "" %></span>
                    </div>
                </div>
            </div>
        </header>

        <main class="content">


            <div class="card">
                <div class="card__hd">
                    <div>
                        <h3 class="card__title" style="margin:0">Users</h3>
                        <div class="card__meta">All registered users</div>
                    </div>

                    <div style="display:flex; gap:10px; flex-wrap:wrap">
                        <% if (currentUser != null && currentUser.getRole() == Role.ADMIN) { %>
                        <a class="btn primary" href="<%=path%>/addUser">+ Add user</a>
                        <% } %>
                    </div>
                </div>

                <div class="card__bd">
                    <table class="table">
                        <tr>
                            <th>Avatar</th>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Surname</th>
                            <th>Email</th>
                            <% if (currentUser != null && (currentUser.getRole() == Role.ADMIN || currentUser.getRole() == Role.MANAGER)) { %>
                            <th>Role</th>
                            <th>Actions</th>
                            <% } %>
                        </tr>

                        <% for (User user : users) { %>
                        <tr>
                            <td>
                                <%
                                    String avatar = (user.getImage() != null)
                                            ? path + "/uploads/" + user.getImage()
                                            : path + "/assets/img/default-avatar.jpg";
                                %>

                                <span class="avatar"
                                      style="display:inline-block;
                                              width:42px;
                                              height:42px;
                                              border-radius:50%;
                                              background-image:url('<%=avatar%>');
                                              background-size:cover;
                                              background-position:center;
                                              background-repeat:no-repeat;">
</span>

                            </td>
                            <td class="muted"><%=user.getId()%>
                            </td>
                            <td><%=user.getName()%>
                            </td>
                            <td><%=user.getSurname()%>
                            </td>
                            <td class="muted"><%=user.getEmail()%>
                            </td>

                            <% if (currentUser != null && (currentUser.getRole() == Role.ADMIN || currentUser.getRole() == Role.MANAGER)) { %>
                            <td><span class="badge"><%=user.getRole()%></span></td>
                            <td>
                                <a class="btn danger" style="padding:8px 10px"
                                   href="<%=path%>/deleteUser?id=<%=user.getId()%>">Delete</a>
                            </td>
                            <% } %>
                        </tr>
                        <% } %>
                    </table>
                </div>
            </div>

        </main>
    </div>
</div>

</body>
</html>

