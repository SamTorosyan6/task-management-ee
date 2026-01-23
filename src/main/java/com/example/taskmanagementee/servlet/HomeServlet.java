package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.Role;
import com.example.taskmanagementee.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(value = "/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getContextPath();
        User currentUser = (User) req.getSession().getAttribute("user");

        if (currentUser == null) {
            resp.sendRedirect(path + "/login");
            return;
        }

        if (currentUser.getRole() == Role.ADMIN) {
            resp.sendRedirect(path + "/adminPage");
        } else if (currentUser.getRole() == Role.MANAGER) {
            resp.sendRedirect(path + "/managerPage");
        } else {
            resp.sendRedirect(path + "/userPage");
        }
    }
}
