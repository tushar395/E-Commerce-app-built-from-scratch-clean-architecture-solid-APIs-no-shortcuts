package com.tushar.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.tushar.connection.DbCon;
import com.tushar.dao.ProductDao;

@WebServlet("/admin-delete-product")
public class AdminDeleteProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        try {
            int id = Integer.parseInt(idStr);

            ProductDao dao = new ProductDao(DbCon.getConnection());
            boolean deleted = dao.deleteProduct(id);

            if (deleted) {
                response.sendRedirect("products-admin.jsp?msg=deleted");
            } else {
                response.getWriter().println("Failed to delete product!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
