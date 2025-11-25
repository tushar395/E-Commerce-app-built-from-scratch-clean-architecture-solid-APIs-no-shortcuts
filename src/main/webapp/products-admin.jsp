<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.tushar.connection.DbCon" %>
<%@ page import="com.tushar.dao.ProductDao" %>
<%@ page import="com.tushar.model.Product" %>

<%
    ProductDao pDao = new ProductDao(DbCon.getConnection());
    List<Product> products = pDao.getAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
<title>Manage Products - Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body>
<%@ include file="include/navbar.jsp" %>

<div class="container mt-4">
    <h2 class="mb-3">Admin: Manage Products</h2>

    <a href="add-product.jsp" class="btn btn-success mb-3">+ Add New Product</a>

    <div class="row">

    <% 
        if (products != null && !products.isEmpty()) {
            for (Product p : products) { 
    %>

        <div class="col-md-3 my-3">
            <div class="card shadow">
                <img src="product_images/<%= p.getImage() %>" class="card-img-top" style="height:180px; object-fit:cover;">

                <div class="card-body">
                    <h5 class="card-title"><%= p.getName() %></h5>
                    <h6 class="text-primary fw-bold">₹ <%= p.getPrice() %></h6>

                    <a href="admin-delete-product?id=<%= p.getId() %>" 
                       class="btn btn-danger btn-sm mt-2"
                       onclick="return confirm('Are you sure you want to delete this product?');">
                       Delete
                    </a>
                </div>
            </div>
        </div>

    <% 
            }
        } else { 
    %>

        <p>No products found!</p>

    <% } %>

    </div>

</div>

</body>
</html>
