package com.example.taskmanagementee.service;

import com.example.taskmanagementee.db.DBConnectionProvider;
import com.example.taskmanagementee.model.Role;
import com.example.taskmanagementee.model.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserService {

    private Connection connection = DBConnectionProvider.getInstance().getConnection();

    public void addUser(User user) {
        String sql = "INSERT INTO user(name, surname, email, role, password, image) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement preparedStatement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            preparedStatement.setString(1, user.getName());
            preparedStatement.setString(2, user.getSurname());
            preparedStatement.setString(3, user.getEmail());
            preparedStatement.setString(4, Role.USER.toString());
            preparedStatement.setString(5, user.getPassword());
            preparedStatement.setString(6, user.getImage());

            preparedStatement.executeUpdate();
            ResultSet resultSet = preparedStatement.getGeneratedKeys();
            if (resultSet.next()) {
                user.setId(resultSet.getInt(1));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void addUserByAdmin(User user) {
        String sql = "INSERT INTO user(name, surname, email, role, password, image) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement preparedStatement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            preparedStatement.setString(1, user.getName());
            preparedStatement.setString(2, user.getSurname());
            preparedStatement.setString(3, user.getEmail());
            preparedStatement.setString(4, String.valueOf(user.getRole()));
            preparedStatement.setString(5, user.getPassword());
            preparedStatement.setString(6, user.getImage());

            preparedStatement.executeUpdate();
            ResultSet resultSet = preparedStatement.getGeneratedKeys();
            if (resultSet.next()) {
                user.setId(resultSet.getInt(1));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<User> getAllUsers() {
        String sql = "SELECT * FROM user";
        List<User> users = new ArrayList<>();
        try (Statement statement = connection.createStatement()) {
            ResultSet resultSet = statement.executeQuery(sql);
            while (resultSet.next()) {
                User user = new User();
                user.setId(resultSet.getInt("id"));
                user.setName(resultSet.getString("name"));
                user.setSurname(resultSet.getString("surname"));
                user.setEmail(resultSet.getString("email"));
                user.setRole(Role.valueOf(resultSet.getString("role")));
                user.setPassword(resultSet.getString("password"));
                user.setImage(resultSet.getString("image"));
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    public void deleteUser(int id) {
        String deleteTasksSql = "DELETE FROM task WHERE user_id = ?";
        String deleteUserSql = "DELETE FROM user WHERE id = ?";

        try {
            connection.setAutoCommit(false);

            try (PreparedStatement psDeleteUserFromTaskSql = connection.prepareStatement(deleteTasksSql);
                 PreparedStatement psDeleteUserFromUserSql = connection.prepareStatement(deleteUserSql)) {

                psDeleteUserFromTaskSql.setInt(1, id);
                psDeleteUserFromTaskSql.executeUpdate();

                psDeleteUserFromUserSql.setInt(1, id);
                psDeleteUserFromUserSql.executeUpdate();
            }

            connection.commit();
        } catch (SQLException e) {
            try { connection.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            e.printStackTrace();
        } finally {
            try { connection.setAutoCommit(true); } catch (SQLException e) { e.printStackTrace(); }
        }
    }


    public User getUserByEmail(String email) {

        List<User> users = getAllUsers();

        for (User user : users) {
            if (email.equals(user.getEmail())){
                return user;
            }
        }
        return null;
    }

    public User getUserByEmailAndPassword(String email, String password) {

        List<User> users = getAllUsers();

        for (User user : users) {
            if (email.equals(user.getEmail()) && password.equals(user.getPassword())){
                return user;
            }
        }
        return null;
    }

    public User getUserById(int userId) {
        List<User> users = getAllUsers();

        for (User user : users) {
            if (userId == user.getId()){
                return user;
            }
        }
        return null;
    }

    public void updateUserImage(int userId, String image) {
        String sql = "UPDATE user SET image = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, image);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

}
