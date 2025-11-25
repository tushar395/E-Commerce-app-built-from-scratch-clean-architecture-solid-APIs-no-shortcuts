package com.tushar.servlet;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.tushar.model.Order;
import com.tushar.model.Product;
import com.tushar.model.User;
import com.tushar.dao.ProductDao;
import com.tushar.connection.DbCon;
@WebServlet("/order-now")
public class OrderNowServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User auth = (User) request.getSession().getAttribute("auth");
        if (auth == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        

        int productId = Integer.parseInt(request.getParameter("id"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        if (quantity <= 0) quantity = 1;

        ProductDao pDao = new ProductDao(DbCon.getConnection());
        Product p = pDao.getSingleProduct(productId);

        if (p == null) {
            response.getWriter().println("Product not found!");
            return;
        }

        Order o = new Order();
        o.setUserId(auth.getId());
        o.setProductId(productId);
        o.setQuantity(quantity);
        o.setTotalAmount(p.getPrice() * quantity);

        request.getSession().setAttribute("pending-order", o);

        response.sendRedirect("payment.jsp");
    }
}
