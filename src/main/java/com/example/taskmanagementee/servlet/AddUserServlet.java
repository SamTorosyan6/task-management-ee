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

@WebServlet(value = "/addUser")
public class AddUserServlet extends HttpServlet {

    UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("WEB-INF/addUser.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {

            String name = req.getParameter("name");
            String surname = req.getParameter("surname");
            String email = req.getParameter("email");
            Role role = Role.valueOf(req.getParameter("role"));
            String password = req.getParameter("password");

            if (name == null || name.trim().isEmpty()
                    || surname == null || surname.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || password == null || password.trim().isEmpty()){

                req.getSession().setAttribute("message", "All fields are required");
                resp.sendRedirect(req.getContextPath() + "/addUser");
                return;
            }

            if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
                req.getSession().setAttribute("message", "Invalid email");
                resp.sendRedirect(req.getContextPath() + "/addUser");
                return;
            }


            if (password.length() < 6) {
                req.getSession().setAttribute("message", "Password must be at least 6 characters");
                resp.sendRedirect(req.getContextPath() + "/addUser");
                return;
            }

            User userByEmail = userService.getUserByEmail(email);

            if (userByEmail == null) {
                req.getSession().setAttribute("message", "Email already exists");
                resp.sendRedirect(req.getContextPath() + "/addUser");
                return;
            }


            User user = new User();
            user.setName(name);
            user.setSurname(surname);
            user.setEmail(email);
            user.setRole(role);
            user.setPassword(password);

            userService.addUserByAdmin(user);

            resp.sendRedirect(req.getContextPath() + "/users");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/addUser?error=true");
        }
    }
}
