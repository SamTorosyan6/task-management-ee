package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.Status;
import com.example.taskmanagementee.model.Task;
import com.example.taskmanagementee.model.User;
import com.example.taskmanagementee.service.TaskService;
import com.example.taskmanagementee.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet(value = "/addTask")
public class AddTaskServlet extends HttpServlet {

    private UserService userService = new UserService();
    private TaskService taskService = new TaskService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("users", userService.getAllUsers());
        req.getRequestDispatcher("WEB-INF/addTask.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {

            String name = req.getParameter("name");
            String description = req.getParameter("description");
            User user = userService.getUserById(Integer.parseInt(req.getParameter("user_id")));
            Status status = Status.valueOf(req.getParameter("status"));
            LocalDateTime deadline = LocalDateTime.parse(req.getParameter("deadline"));

            if (name == null || name.trim().isEmpty()) {
                req.getSession().setAttribute("message", "Name is required");
                resp.sendRedirect(req.getContextPath() + "/addTask");
                return;
            }

            if (description == null || description.trim().isEmpty()) {
                req.getSession().setAttribute("message", "Description is required");
                resp.sendRedirect(req.getContextPath() + "/addTask");
                return;
            }


            if (user == null) {
                req.getSession().setAttribute("message", "User not found");
                resp.sendRedirect(req.getContextPath() + "/addTask");
                return;
            }

            Task task = new Task();
            task.setName(name);
            task.setDescription(description);
            task.setUser(user);
            task.setStatus(status);
            task.setDeadline(deadline);

            taskService.addTask(task);

            resp.sendRedirect(req.getContextPath() + "/tasks");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/addTask?error=true");
        }
    }
}
