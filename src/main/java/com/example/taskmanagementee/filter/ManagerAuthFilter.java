package com.example.taskmanagementee.filter;


import com.example.taskmanagementee.model.Role;
import com.example.taskmanagementee.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebFilter(urlPatterns = {
        "/managerPage",
        "/deleteUser",
        "/tasks",
        "/changeTask",
        "/deleteTask",
        "/addTask"
})
public class ManagerAuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        if (servletRequest instanceof HttpServletRequest request) {
            User user = (User) request.getSession().getAttribute("user");
            if (user != null && (user.getRole() == Role.MANAGER || user.getRole() == Role.ADMIN)) {
                filterChain.doFilter(servletRequest, servletResponse);
            } else {
                ((HttpServletResponse) servletResponse).sendRedirect(request.getContextPath() + "/");
            }
        }
    }
}