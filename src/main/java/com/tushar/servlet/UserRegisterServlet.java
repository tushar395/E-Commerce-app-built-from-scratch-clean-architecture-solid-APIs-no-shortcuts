package com.tushar.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.tushar.connection.DbCon;
import com.tushar.dao.ProductDao;
import com.tushar.dao.UserDao;
import com.tushar.model.User;
@WebServlet("/user-register")
public class UserRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User u = new User();
        u.setName(request.getParameter("name"));
        u.setEmail(request.getParameter("email"));
        u.setPassword(request.getParameter("password"));
        u.setRole("user");

        try {
            UserDao dao = new UserDao(DbCon.getConnection());
            boolean saved = dao.register(u);

            if (saved) {
                response.sendRedirect("login.jsp?msg=registered");
            } else {
                response.getWriter().println("Failed to register user.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
