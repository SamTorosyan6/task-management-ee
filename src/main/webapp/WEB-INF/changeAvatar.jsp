<%@ page import="com.example.taskmanagementee.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Change photo</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/app.css">
</head>
<body class="app">

<%
    String path = request.getContextPath();
    User currentUser = (User) session.getAttribute("user");
    String img = (currentUser != null && currentUser.getImage() != null)
            ? (path + "/uploads/" + currentUser.getImage())
            : null;
%>

<div class="content" style="margin-top:30px">
    <div class="card" style="max-width:520px; margin:0 auto">
        <div class="card__hd">
            <div>
                <h3 class="card__title" style="margin:0">Change profile photo</h3>
                <div class="card__meta">Upload a new image (png/jpg/jpeg/webp)</div>
            </div>
            <a class="btn ghost" href="<%=path%>/userPage">Back</a>
        </div>

        <div class="card__bd">
            <% if (img != null) { %>
            <div style="display:flex; gap:12px; align-items:center; margin-bottom:14px">
                <span class="avatar" style="background-image:url('<%=img%>')"></span>
                <div class="card__meta">Current photo</div>
            </div>
            <% } %>

            <form class="form" action="<%=path%>/changeAvatar" method="POST" enctype="multipart/form-data">
                <div class="field">
                    <label>New photo</label>
                    <input type="file" name="image" accept="image/*" required>
                </div>

                <div style="display:flex; gap:10px; margin-top:6px">
                    <button class="btn primary" type="submit">Save</button>
                    <a class="btn ghost" href="<%=path%>/userPage">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>
