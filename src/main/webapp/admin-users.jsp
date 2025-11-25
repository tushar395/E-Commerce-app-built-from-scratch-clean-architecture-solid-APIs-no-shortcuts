<%@ page import="java.util.*" %>
<%@ page import="com.tushar.dao.UserDao" %>
<%@ page import="com.tushar.model.User" %>
<%@ page import="com.tushar.connection.DbCon" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<%
    UserDao dao = new UserDao(DbCon.getConnection());
    List<User> list = dao.getAllUsers();
%>

<!DOCTYPE html>
<html>
<head>
<title>Users List</title>
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body>

<div class="container mt-4">
    <h2 class="mb-4">👤 Registered Users</h2>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Role</th>
            </tr>
        </thead>

        <tbody>
            <% for (User u : list) { %>
            <tr>
                <td><%= u.getId() %></td>
                <td><%= u.getName() %></td>
                <td><%= u.getEmail() %></td>
                <td><%= u.getRole() %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

</body>
</html>
