package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.Role;
import com.example.taskmanagementee.model.User;
import com.example.taskmanagementee.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(value = "/login")
public class LoginServlet extends HttpServlet {

    UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.getRequestDispatcher("WEB-INF/login.jsp").forward(req, resp);

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            req.getSession().setAttribute("message", "Email and password are required");
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            req.getSession().setAttribute("message", "Invalid email format");
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = userService.getUserByEmailAndPassword(email, password);
        if (user == null) {
            req.getSession().setAttribute("message", "Invalid email or password");
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (user.getRole() == Role.ADMIN) {
            req.getSession().setAttribute("user", user);
            resp.sendRedirect(req.getContextPath() + "/adminPage");
        } else if (user.getRole() == Role.USER) {
            req.getSession().setAttribute("user", user);
            resp.sendRedirect(req.getContextPath() + "/userPage");
        } else if (user.getRole() == Role.MANAGER) {
            req.getSession().setAttribute("user", user);
            resp.sendRedirect(req.getContextPath() + "/managerPage");
        } else {
            resp.sendRedirect(req.getContextPath() + "/login?error=Invalid credentials");
        }
    }
}
