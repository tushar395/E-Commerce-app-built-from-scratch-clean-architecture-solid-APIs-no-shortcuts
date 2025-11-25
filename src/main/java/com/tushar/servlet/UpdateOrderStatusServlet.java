package com.tushar.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.tushar.connection.DbCon;
import com.tushar.dao.OrderDao;

@WebServlet("/update-order-status")
public class UpdateOrderStatusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        try {
            OrderDao dao = new OrderDao(DbCon.getConnection());
            dao.updateOrderStatus(id, status);

            response.sendRedirect("orders-admin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
