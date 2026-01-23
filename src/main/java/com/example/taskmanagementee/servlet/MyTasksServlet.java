package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.Task;
import com.example.taskmanagementee.model.User;
import com.example.taskmanagementee.service.TaskService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(value = "/myTasks")
public class MyTasksServlet extends HttpServlet {

    private TaskService taskService = new TaskService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("user");
        List<Task> tasks = taskService.getAllCurrentUserTasks(currentUser.getId());
        req.setAttribute("tasks",tasks);
        req.getRequestDispatcher("WEB-INF/myTasks.jsp").forward(req, resp);
    }
}
