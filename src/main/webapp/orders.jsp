<%@page import="com.tushar.connection.DbCon"%>
<%@page import="com.tushar.dao.OrderDao"%>
<%@page import="com.tushar.model.*"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
User auth = (User) session.getAttribute("auth");
if (auth == null) {
    response.sendRedirect("login.jsp");
    return;
}

OrderDao oDao = new OrderDao(DbCon.getConnection());
List<Order> orders = oDao.getOrdersByUser(auth.getId());
%>

<!DOCTYPE html>
<html>
<head>
<title>Your Orders</title>

<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
body {
    background: #f4f7fc;
    font-family: 'Arial';
}

/* Page title animation */
.page-title {
    text-align:center;
    font-weight:bold;
    margin-top:20px;
    font-size:32px;
    animation: fadeDown 0.8s ease;
}

@keyframes fadeDown {
  from { opacity:0; transform: translateY(-20px); }
  to { opacity:1; transform: translateY(0); }
}

/* Card animation */
.order-card {
    animation: fadeIn 0.6s ease;
}

@keyframes fadeIn {
  from { opacity:0; transform: scale(0.95); }
  to { opacity:1; transform: scale(1); }
}

.badge-pending { background-color: orange; }
.badge-completed { background-color: green; }
.badge-cancelled { background-color: red; }
</style>

</head>

<body>

<h2 class="page-title">📦 Your Orders</h2>

<div class="container mt-4">

<%
if (orders == null || orders.isEmpty()) {
%>
    <div class="alert alert-info text-center">
        You have no orders yet.
    </div>
<%
} else {
    for (Order o : orders) {

        String statusClass = "badge-pending";
        if ("Completed".equalsIgnoreCase(o.getPaymentStatus())) statusClass = "badge-completed";
        if ("Cancelled".equalsIgnoreCase(o.getPaymentStatus())) statusClass = "badge-cancelled";
%>

<div class="card mb-3 shadow order-card">
    <div class="card-body d-flex">

        <!-- PRODUCT IMAGE -->
        <img src="product_images/<%= o.getProductImage() %>"
             width="90" height="90"
             class="me-3"
             style="border-radius:8px; object-fit:cover;">

        <div>
            <!-- PRODUCT NAME -->
            <h5 class="card-title"><%= o.getProductName() %></h5>

            <p class="card-text">
                <strong>Total Amount:</strong> ₹<%= o.getTotalAmount() %> <br>
                <strong>Status:</strong>
                <span class="badge <%= statusClass %>">
                    <%= o.getPaymentStatus() %>
                </span> <br>
                <strong>Order Date:</strong> <%= o.getOrderDate() %>
            </p>
        </div>
    </div>
</div>

<%
    }
}
%>

</div>

</body>
</html>
