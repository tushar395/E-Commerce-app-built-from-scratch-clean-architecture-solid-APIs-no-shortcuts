<%@ page import="com.tushar.model.User" %>
<meta charset="UTF-8">
<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 --%>
<%
    User auth = (User) session.getAttribute("auth");
    int cartCount = 0;
    if (session.getAttribute("cart-list") != null) {
        cartCount = ((java.util.List)session.getAttribute("cart-list")).size();
    }
%>

<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">E-Commerce Cart</a>

        <ul class="navbar-nav ms-auto">
            
            <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>

            <li class="nav-item">
                <a class="nav-link" href="cart.jsp">
                    Cart <span class="badge bg-danger"><%= cartCount %></span>
                </a>
            </li>

            <% if (auth == null) { %>
                <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
            <% } else { %>
                <% if ("admin".equals(auth.getRole())) { %>
                    <li class="nav-item">
                        <a class="nav-link text-warning" href="admin-dashboard.jsp">Admin Panel</a>
                    </li>
                <% } %>

                <li class="nav-item"><a class="nav-link" href="log-out">Logout</a></li>
            <% } %>

        </ul>
    </div>
</nav>