package com.tushar.servlet;

import java.io.IOException;
import java.util.List;

import com.tushar.model.Product;
import com.tushar.dao.ProductDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/home")
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {

        ProductDao pdao = new ProductDao(null);
        List<Product> products = pdao.getAllProducts();

        req.setAttribute("products", products);

        HttpSession session = req.getSession();
        Object cart = session.getAttribute("cart_list");
        if (cart == null) {
            session.setAttribute("cart_list", null);
        }

        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }
}
