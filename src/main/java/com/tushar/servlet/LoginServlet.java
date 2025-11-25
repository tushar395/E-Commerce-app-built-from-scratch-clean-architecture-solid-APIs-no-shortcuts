package com.tushar.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import com.tushar.connection.DbCon;
import com.tushar.dao.UserDao;
import com.tushar.model.User;

@WebServlet("/user-login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("login-email");
        String password = request.getParameter("login-password");
        String role = request.getParameter("role");   // <--- NEW

        try {
            UserDao udao = new UserDao(DbCon.getConnection());
            User user = udao.login(email, password);   // <--- PASS ROLE

            if (user != null) {
                request.getSession().setAttribute("auth", user);

                if ("admin".equals(role)) {
                    response.sendRedirect("admin-dashboard.jsp");
                } else {
                    response.sendRedirect("index.jsp");
                }

            } else {
                response.getWriter().println("Login failed!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
