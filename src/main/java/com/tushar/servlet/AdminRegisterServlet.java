package com.tushar.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import com.tushar.connection.DbCon;
import com.tushar.dao.UserDao;
import com.tushar.model.User;

/**
 * Servlet implementation class AdminRegisterServlet
 */
@WebServlet("/admin-register")
public class AdminRegisterServlet extends HttpServlet {

    private static final String ADMIN_SECRET = "Tushar-bhai-4545"; // Your secret key

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String secret = request.getParameter("secret");

        PrintWriter out = response.getWriter();

        // Step 1: validate secret key
        if (!ADMIN_SECRET.equals(secret)) {
            out.println("<h3>❌ Invalid Admin Secret Key</h3>");
            return;
        }

        // Step 2: create admin user
        User admin = new User();
        admin.setName(name);
        admin.setEmail(email);
        admin.setPassword(password);
        admin.setRole("admin");

        try {
            UserDao dao = new UserDao(DbCon.getConnection());
            boolean inserted = dao.register(admin);

            if (inserted) {
                response.sendRedirect("login.jsp?msg=admin-created");
            } else {
                out.println("❌ Admin Account Not Created!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
