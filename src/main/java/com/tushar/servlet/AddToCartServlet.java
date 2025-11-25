package com.tushar.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.tushar.model.Cart;
import com.tushar.model.Product;
import com.tushar.model.User;
import com.tushar.dao.ProductDao;
import com.tushar.connection.DbCon;

@WebServlet("/add-to-cart")
public class AddToCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        
        
        User auth = (User) request.getSession().getAttribute("auth");

        if (auth == null) {
            response.sendRedirect("login.jsp");
            return;
        }


        try (PrintWriter out = response.getWriter()) {

            int id = Integer.parseInt(request.getParameter("id"));

            ProductDao pdao = new ProductDao(DbCon.getConnection());
            Product product = pdao.getSingleProduct(id);

            if (product == null) {
                out.println("<h3 style='color:red;text-align:center;'>Product not found.</h3>");
                return;
            }

            Cart cartItem = new Cart(product); // uses your working Cart(Product) constructor

            HttpSession session = request.getSession();
            ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");

            if (cartList == null) {
                // first item
                cartList = new ArrayList<>();
                cartList.add(cartItem);
                session.setAttribute("cart-list", cartList);
                response.sendRedirect("index.jsp");
            } else {

                boolean exists = false;

                for (Cart c : cartList) {
                    if (c.getId() == id) { // inherited from Product
                        exists = true;
                        out.println("<h3 style='color:red; text-align:center;'>Item Already in Cart. "
                                + "<a href='cart.jsp'>Go to Cart</a></h3>");
                        break;
                    }
                }

                if (!exists) {
                    cartList.add(cartItem);
                    response.sendRedirect("index.jsp");
                }
            }
        }
    }
}
