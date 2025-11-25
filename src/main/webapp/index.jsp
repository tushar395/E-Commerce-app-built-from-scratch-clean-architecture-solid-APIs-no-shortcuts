<%@page import="java.util.*"%>
<%@page import="com.tushar.connection.DbCon"%>
<%@page import="com.tushar.dao.ProductDao"%>
<%@page import="com.tushar.model.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    ProductDao pDao = new ProductDao(DbCon.getConnection());
    List<Product> products = pDao.getAllProducts();
  
%>

<!DOCTYPE html>
<html>
<head>
<%@include file="/include/head.jsp"%>
<title>E-Commerce Cart</title>
</head>

<body>

<%@ include file="include/navbar.jsp" %>


<div class="container">
    <div class="card-header my-3">All Products</div>
    <div class="row">

        <% for (Product p : products) { %>

        <div class="col-md-3 my-3">
            <div class="card w-100">
                <img class="card-img-top" src="product_images/<%=p.getImage()%>">

                <div class="card-body">
                    <h5><%=p.getName()%></h5>
                    <h6>Price: ₹<%=p.getPrice()%></h6>
                    <h6>Category: <%=p.getCategory()%></h6>

                    <div class="mt-3 d-flex justify-content-between">

                        <% if (auth == null) { %>
                            <a class="btn btn-dark" href="login.jsp">Add to Cart</a>
                            <a class="btn btn-primary" href="login.jsp">Buy Now</a>
                        <% } else { %>
                            <a class="btn btn-dark" href="add-to-cart?id=<%=p.getId()%>">Add to Cart</a>
                            <a class="btn btn-primary" href="order-now?quantity=1&id=<%=p.getId()%>">Buy Now</a>
                        <% } %>

                    </div>

                </div>
            </div>
        </div>

        <% } %>

    </div>
</div>

<%@include file="/include/footer.jsp"%>

</body>
</html>
