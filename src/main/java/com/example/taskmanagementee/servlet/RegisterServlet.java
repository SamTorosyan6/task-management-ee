package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.Role;
import com.example.taskmanagementee.model.User;
import com.example.taskmanagementee.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.Part;
import java.io.File;
import java.nio.file.Paths;

import java.io.IOException;

@WebServlet(value = "/register")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 6 * 1024 * 1024
)
public class RegisterServlet extends HttpServlet {

    UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("WEB-INF/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String name = req.getParameter("name");
        String surname = req.getParameter("surname");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (name == null || name.trim().isEmpty()
                || surname == null || surname.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            req.getSession().setAttribute("message", "All fields are required");
            resp.sendRedirect(req.getContextPath() + "/register");
            return;
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            req.getSession().setAttribute("message", "Invalid email");
            resp.sendRedirect(req.getContextPath() + "/register");
            return;
        }

        if (password.length() < 6) {
            req.getSession().setAttribute("message", "Password must be at least 6 characters");
            resp.sendRedirect(req.getContextPath() + "/register");
            return;
        }

        if (userService.getUserByEmail(email) != null) {
            req.getSession().setAttribute("message", "Email already exists");
            resp.sendRedirect(req.getContextPath() + "/register");
            return;
        }

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        String savedFileName = null;

        Part imagePart = req.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0) {
            String submitted = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
            String ext = "";
            int dot = submitted.lastIndexOf('.');
            if (dot > 0) ext = submitted.substring(dot).toLowerCase();

            if (!(ext.equals(".png") || ext.equals(".jpg") || ext.equals(".jpeg") || ext.equals(".webp"))) {
                req.getSession().setAttribute("message", "Only image files are allowed (png/jpg/jpeg/webp)");
                resp.sendRedirect(req.getContextPath() + "/register");
                return;
            }

            savedFileName = "u_" + System.currentTimeMillis() + ext;
            imagePart.write(uploadPath + File.separator + savedFileName);
        }

        User user = new User();
        user.setName(name);
        user.setSurname(surname);
        user.setEmail(email);
        user.setRole(Role.USER);
        user.setPassword(password);
        user.setImage(savedFileName);

        userService.addUser(user);

        req.getSession().setAttribute("message", "User registered successfully");
        resp.sendRedirect(req.getContextPath() + "/login");
    }




}
