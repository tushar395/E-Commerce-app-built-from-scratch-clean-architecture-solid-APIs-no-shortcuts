<%@page import="com.tushar.connection.DbCon"%>
<%@page import="com.tushar.dao.ProductDao"%>
<%@page import="com.tushar.model.*"%>
<%@page import="java.util.*"%>
<%@page import="java.text.DecimalFormat"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%
DecimalFormat dcf = new DecimalFormat("#.##");
request.setAttribute("dcf", dcf);


ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
List<Cart> cartProduct = null;

if (cart_list != null) {
    ProductDao pDao = new ProductDao(DbCon.getConnection());
    cartProduct = pDao.getCartProducts(cart_list);
    double total = pDao.getTotalCartPrice(cart_list);

    request.setAttribute("total", total);
    request.setAttribute("cart_list", cart_list);
}
%>




<!DOCTYPE html>
<html>
<head>
<title>E-Commerce Cart</title>

<style type="text/css">
.table tbody td {
    vertical-align: middle;
}
.btn-incre, .btn-decre {
    box-shadow: none;
    font-size: 25px;
}
</style>
</head>

<body>

<div class="container my-3">
    <div class="d-flex py-3">
        <h3>Total Price: $ <%= (request.getAttribute("total") != null) ? dcf.format(request.getAttribute("total")) : 0 %></h3>
        <a class="mx-3 btn btn-primary" href="cart-check-out">Check Out</a>
    </div>

    <table class="table table-light">
        <thead>
            <tr>
                <th>Name</th>
                <th>Category</th>
                <th>Price</th>
                <th>Buy Now</th>
                <th>Cancel</th>
            </tr>
        </thead>
        <tbody>

        <%
        if (cartProduct != null) {
            for (Cart c : cartProduct) {
        %>

            <tr>
                <td><%= c.getName() %></td>
                <td><%= c.getCategory() %></td>
                <td><%= dcf.format(c.getPrice()) %></td>

                <td>
                    <form action="order-now" method="post">
                        <input type="hidden" name="id" value="<%= c.getId() %>">

                        <div class="form-group d-flex justify-content-between">
                            <a class="btn btn-sm btn-incre" 
                               href="quantity-inc-dec?action=inc&id=<%=c.getId()%>">
                               <i class="fas fa-plus-square"></i></a>

                            <input type="text" name="quantity" class="form-control" value="<%= c.getQuantity() %>" readonly>

                            <a class="btn btn-sm btn-decre" 
                               href="quantity-inc-dec?action=dec&id=<%=c.getId()%>">
                               <i class="fas fa-minus-square"></i></a>
                        </div>

                        <button type="submit" class="btn btn-primary btn-sm">Buy</button>
                    </form>
                </td>

                <td>
                    <a href="remove-from-cart?id=<%= c.getId() %>" class="btn btn-danger btn-sm">Remove</a>
                </td>
            </tr>

        <%
            }
        }
        %>

        </tbody>
    </table>
</div>

<%@ include file="include/footer.jsp" %>

</body>
</html>
