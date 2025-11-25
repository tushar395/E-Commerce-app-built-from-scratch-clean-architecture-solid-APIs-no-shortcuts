<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tushar.model.User" %>

<%
    User admin = (User) session.getAttribute("adminAuth");
    if (admin == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Admin Dashboard - MyShop</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
      rel="stylesheet">

<style>
body {
    background:#f4f4f4;
    font-family: Arial;
}

.navbar-dark {
    background:#222;
}

.card-box {
    padding:25px;
    background:white;
    border-radius:10px;
    box-shadow:0 4px 12px rgba(0,0,0,0.1);
    transition:0.3s;
}
.card-box:hover {
    transform: translateY(-4px);
}

h3 {
    font-weight:bold;
}
</style>
</head>

<body>

<nav class="navbar navbar-dark px-3">
    <a class="navbar-brand" href="#">🛒 MyShop Admin</a>
    <a class="btn btn-light" href="logout.jsp">Logout</a>
</nav>

<div class="container mt-4">

    <h3>Welcome, <%= admin.getName() %></h3>
    <p class="text-muted">Manage store operations effectively.</p>

    <div class="row mt-4">

        <!-- Manage Products -->
        <div class="col-md-4">
            <div class="card-box">
                <h4>📦 Manage Products</h4>
                <p>Add, update or delete products.</p>
                <a class="btn btn-dark w-100" href="products-admin.jsp">Open</a>
            </div>
        </div>

        <!-- Manage Orders -->
        <div class="col-md-4">
            <div class="card-box">
                <h4>📑 Orders</h4>
                <p>View all orders and update status.</p>
                <a class="btn btn-dark w-100" href="admin-orders.jsp">Open</a>
            </div>
        </div>

        <!-- Manage Users -->
        <div class="col-md-4">
            <div class="card-box">
                <h4>👤 Users & Admins</h4>
                <p>Manage registered users & admin accounts.</p>

                <a href="admin-users.jsp" class="btn btn-info w-100 mb-2">
                    👥 View Users & admins
                </a>

                <a href="admin-register.jsp" class="btn btn-warning w-100">
                    ➕ Register New Admin
                </a>
            </div>
        </div>

    </div>
</div>

</body>
</html>
