package com.tushar.servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;

import com.tushar.connection.DbCon;
import com.tushar.dao.OrderDao;
import com.tushar.model.Cart;
import com.tushar.model.Order;
import com.tushar.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart-check-out")
public class CheckOutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession();
            ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");
            User auth = (User) session.getAttribute("auth");

            if (auth == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            if (cartList == null || cartList.size() == 0) {
                response.sendRedirect("cart.jsp");
                return;
            }

            OrderDao oDao = new OrderDao(DbCon.getConnection());

            for (Cart c : cartList) {
                double totalAmount = c.getQuantity() * c.getPrice();

                Order order = new Order(
                );

                boolean inserted = oDao.insertOrder(order);
                if (!inserted) break;
            }

            cartList.clear();
            response.sendRedirect("orders.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
