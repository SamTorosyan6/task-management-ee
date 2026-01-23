package com.example.taskmanagementee.servlet;

import com.example.taskmanagementee.model.Task;
import com.example.taskmanagementee.service.TaskService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(value = "/tasks")
public class TasksServlet extends HttpServlet {

    TaskService taskService = new TaskService();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<Task> tasks = taskService.getAllTasks();
        req.setAttribute("tasks",tasks);
        req.getRequestDispatcher("WEB-INF/tasks.jsp").forward(req, resp);

    }

}
