package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.User;
import com.example.taskmanagementee.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 6 * 1024 * 1024
)
@WebServlet(urlPatterns = "/changeAvatar")
public class ChangeAvatarServlet extends HttpServlet {

    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("user");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("WEB-INF/changeAvatar.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("user");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        Part imagePart = req.getPart("image");
        if (imagePart == null || imagePart.getSize() == 0) {
            resp.sendRedirect(req.getContextPath() + "/changeAvatar");
            return;
        }

        String submitted = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
        String ext = "";
        int dot = submitted.lastIndexOf('.');
        if (dot > 0) ext = submitted.substring(dot).toLowerCase();

        if (!(ext.equals(".png") || ext.equals(".jpg") || ext.equals(".jpeg") || ext.equals(".webp"))) {
            req.getSession().setAttribute("message", "Only image files are allowed (png/jpg/jpeg/webp)");
            resp.sendRedirect(req.getContextPath() + "/changeAvatar");
            return;
        }

        String savedFileName = "u_" + currentUser.getId() + "_" + System.currentTimeMillis() + ext;
        imagePart.write(uploadPath + File.separator + savedFileName);

        // DB update
        userService.updateUserImage(currentUser.getId(), savedFileName);

        // Session update
        currentUser.setImage(savedFileName);
        req.getSession().setAttribute("user", currentUser);

        resp.sendRedirect(req.getContextPath() + "/userPage");
    }
}
