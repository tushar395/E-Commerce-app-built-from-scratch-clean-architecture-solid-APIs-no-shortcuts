package com.tushar.servlet;

import java.io.IOException;
import java.time.LocalDate;

import com.tushar.connection.DbCon;
import com.tushar.dao.OrderDao;
import com.tushar.model.Order;
import com.tushar.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/process-payment")
public class ProcessPaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain");  // force text output so white page won’t hide errors

        HttpSession session = request.getSession();

        User auth = (User) session.getAttribute("auth");
        Order pending = (Order) session.getAttribute("pending-order");

        if (auth == null) {
            response.getWriter().println("ERROR: auth is NULL");
            return;
        }
        if (pending == null) {
            response.getWriter().println("ERROR: pending-order is NULL");
            return;
        }

        // Debug values
        response.getWriter().println("DEBUG: User = " + auth.getEmail());
        response.getWriter().println("DEBUG: Product = " + pending.getProductId());
        response.getWriter().println("DEBUG: Amount = " + pending.getTotalAmount());
        response.getWriter().println("DEBUG: Qty = " + pending.getQuantity());

        // Set order date
        pending.setOrderDate(LocalDate.now().toString());
        pending.setPaymentStatus("Completed");

        OrderDao oDao = new OrderDao(DbCon.getConnection());
        boolean saved = oDao.insertOrder(pending);

        if (saved) {
            session.removeAttribute("pending-order");
            response.sendRedirect("payment-success.jsp");
        } else {
            response.getWriter().println("ERROR: insertOrder() returned FALSE");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
