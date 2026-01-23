package com.example.taskmanagementee.service;

import com.example.taskmanagementee.db.DBConnectionProvider;
import com.example.taskmanagementee.model.Status;
import com.example.taskmanagementee.model.Task;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TaskService {

    private Connection connection = DBConnectionProvider.getInstance().getConnection();
    private UserService userService = new UserService();

    public void addTask(Task task) {
        String sql = "INSERT INTO task(name, description, user_id, status, deadline) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement preparedStatement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            preparedStatement.setString(1, task.getName());
            preparedStatement.setString(2, task.getDescription());
            preparedStatement.setInt(3, task.getUser().getId());
            preparedStatement.setString(4, String.valueOf(task.getStatus()));
            if (task.getDeadline() != null) {
                preparedStatement.setTimestamp(5, Timestamp.valueOf(task.getDeadline()));
            } else {
                preparedStatement.setNull(5, Types.TIMESTAMP);
            }

            preparedStatement.executeUpdate();
            ResultSet resultSet = preparedStatement.getGeneratedKeys();
            if (resultSet.next()) {
                task.setId(resultSet.getInt(1));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteTask(int id) {

        String sql = "DELETE FROM task WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            statement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void changeTask(Task task) {
        String sql = "UPDATE task SET name = ?, description = ?, user_id = ?, status = ?, deadline = ? WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, task.getName());
            statement.setString(2, task.getDescription());
            statement.setInt(3, task.getUser().getId());
            statement.setString(4, String.valueOf(task.getStatus()));
            if (task.getDeadline() != null) {
                statement.setTimestamp(5, Timestamp.valueOf(task.getDeadline()));
            } else {
                statement.setNull(5, Types.TIMESTAMP);
            }
            statement.setInt(6, task.getId());
            statement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Task> getAllTasks() {
        String sql = "SELECT * FROM task";
        List<Task> tasks = new ArrayList<>();
        try (Statement statement = connection.createStatement()) {
            ResultSet resultSet = statement.executeQuery(sql);
            while (resultSet.next()) {
                Task task = new Task();
                task.setId(resultSet.getInt("id"));
                task.setName(resultSet.getString("name"));
                task.setDescription(resultSet.getString("description"));
                task.setUser(userService.getUserById(resultSet.getInt("user_id")));
                task.setStatus(Status.valueOf(resultSet.getString("status")));
                Timestamp ts = resultSet.getTimestamp("deadline");
                if (ts != null) {
                    task.setDeadline(ts.toLocalDateTime());
                } else {
                    task.setDeadline(null);
                }
                tasks.add(task);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }


    public List<Task> getAllCurrentUserTasks(int id) {

        String sql = "SELECT * FROM task WHERE user_id = ?";
        List<Task> tasks = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            ResultSet resultSet = statement.executeQuery();
            while (resultSet.next()) {
                Task task = new Task();
                task.setId(resultSet.getInt("id"));
                task.setName(resultSet.getString("name"));
                task.setDescription(resultSet.getString("description"));
                task.setUser(userService.getUserById(resultSet.getInt("user_id")));
                task.setStatus(Status.valueOf(resultSet.getString("status")));
                Timestamp ts = resultSet.getTimestamp("deadline");
                if (ts != null) {
                    task.setDeadline(ts.toLocalDateTime());
                } else {
                    task.setDeadline(null);
                }
                tasks.add(task);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }

    public Task getTaskById(int id) {

        List<Task> tasks = getAllTasks();

        for (Task task : tasks) {
            if (id == task.getId()){
                return task;
            }
        }
        return null;
    }
}
