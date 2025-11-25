package com.tushar.servlet;

import java.io.IOException;

import com.tushar.connection.DbCon;
import com.tushar.dao.ProductDao;
import com.tushar.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin-add-product")
public class AdminAddProductServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String name = request.getParameter("pname");
            String category = request.getParameter("ptype");
            String info = request.getParameter("pinfo");
            double price = Double.parseDouble(request.getParameter("pprice"));
            int qty = Integer.parseInt(request.getParameter("pquantity"));
            String image = request.getParameter("image");

            Product p = new Product();
            p.setName(name);
            p.setCategory(category);
            p.setDescription(info);
            p.setPrice(price);
            p.setQuantity(qty);
            p.setImage(image);

            ProductDao dao = new ProductDao(DbCon.getConnection());
            boolean saved = dao.saveProduct(p);

            if (saved) {
                request.setAttribute("message", "Product added successfully!");
            } else {
                request.setAttribute("message", "Failed to add product!");
            }

            request.getRequestDispatcher("add-product.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
