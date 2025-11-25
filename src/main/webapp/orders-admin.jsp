<%@ page import="java.util.*" %>
<%@ page import="com.tushar.dao.OrderDao" %>
<%@ page import="com.tushar.model.Order" %>
<%@ page import="com.tushar.connection.DbCon" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<%
    OrderDao dao = new OrderDao(DbCon.getConnection());

    int total = dao.getTotalOrders();
    int completed = dao.getCompletedOrders();
    int pending = dao.getPendingOrders();
    int cancelled = dao.getCancelledOrders();

    List<Order> list = dao.getAllOrders(); // order table data
%>






<!DOCTYPE html>
<html>
<head>
<title>Admin - Orders</title>
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body>

<div class="container mt-4">
    <h2 class="mb-4">📦 All Orders</h2>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>User ID</th>
                <th>Product ID</th>
                <th>Qty</th>
                <th>Total (₹)</th>
                <th>Status</th>
                <th>Update</th>
            </tr>
        </thead>

        <tbody>
            <% 
               for (Order o : list) { 
            %>
            <tr>
                <td><%= o.getOrderId() %></td>
                <td><%= o.getUserId() %></td>
                <td><%= o.getProductId() %></td>
                <td><%= o.getQuantity() %></td>
                <td><%= o.getTotalAmount() %></td>
                <td><%= o.getPaymentStatus() %></td>

                <td>
                    <a class="btn btn-success btn-sm"
                       href="update-order-status?id=<%=o.getOrderId()%>&status=Completed">
                       Complete
                    </a>

                    <a class="btn btn-danger btn-sm"
                       href="update-order-status?id=<%=o.getOrderId()%>&status=Cancelled">
                       Cancel
                    </a>
                </td>
            </tr>
            <% } %>
            
            
            
            <div class="row my-4">
    <div class="col-md-3">
        <div class="card bg-primary text-white p-3">
            <h5>Total Orders</h5>
            <h3><%= total %></h3>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-success text-white p-3">
            <h5>Completed</h5>
            <h3><%= completed %></h3>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-warning text-dark p-3">
            <h5>Pending</h5>
            <h3><%= pending %></h3>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-danger text-white p-3">
            <h5>Cancelled</h5>
            <h3><%= cancelled %></h3>
        </div>
    </div>
</div>
            
        </tbody>
    </table>
</div>

</body>
</html>
