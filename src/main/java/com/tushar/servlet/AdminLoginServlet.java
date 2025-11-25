package com.tushar.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.tushar.connection.DbCon;
import com.tushar.dao.UserDao;
import com.tushar.model.User;
@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("admin-login.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            UserDao dao = new UserDao(DbCon.getConnection());
            User user = dao.login(email, password);

            if (user != null && "admin".equalsIgnoreCase(user.getRole())) {
                request.getSession().setAttribute("adminAuth", user);
                response.sendRedirect("admin-dashboard.jsp");
            } else {
                request.setAttribute("message", "Invalid Admin Credentials!");
                request.getRequestDispatcher("admin-login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
