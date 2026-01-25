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
import java.util.List;

@WebServlet(value = "/changeTask")
public class ChangeTaskServlet extends HttpServlet {

    TaskService taskService = new TaskService();
    UserService userService = new UserService();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));

        List<User> users = userService.getAllUsers();
        req.setAttribute("users", users);

        req.setAttribute("task", taskService.getTaskById(id));
        req.getRequestDispatcher("WEB-INF/changeTask.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Task task = taskService.getTaskById(id);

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

        task.setName(name);
        task.setDescription(description);
        task.setUser(user);
        task.setStatus(status);
        task.setDeadline(deadline);

        taskService.changeTask(task);

        resp.sendRedirect(req.getContextPath() + "/myTasks");
    }
}
