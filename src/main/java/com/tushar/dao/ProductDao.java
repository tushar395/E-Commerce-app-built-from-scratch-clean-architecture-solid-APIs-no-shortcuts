package com.tushar.dao;

import java.sql.*;
import java.util.*;

import com.tushar.model.Cart;
import com.tushar.model.Product;

public class ProductDao {

    private Connection conn;

    public ProductDao(Connection conn) {
        this.conn = conn;
    }

    // ✅ ADD HERE: getAllProducts()
    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        String query = "SELECT * FROM products";

        try {
            PreparedStatement pst = this.conn.prepareStatement(query);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
            	Product p = new Product(
            		    rs.getInt("id"),
            		    rs.getString("name"),
            		    rs.getString("description"),
            		    rs.getString("category"),
            		    rs.getDouble("price"),
            		    rs.getInt("quantity"),
            		    rs.getString("image")
            		);

                products.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return products;
    }
    public Product getSingleProduct1(int id) {
        Product product = null;

        try {
            String query = "SELECT * FROM products WHERE id=?";
            PreparedStatement pst = this.conn.prepareStatement(query);
            pst.setInt(1, id);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                product = new Product(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("category"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("quantity"),
                    rs.getString("image")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return product;
    }


    public Product getSingleProduct(int id) {
        Product product = null;

        try {
            String query = "SELECT * FROM products WHERE id=?";
            PreparedStatement pst = this.conn.prepareStatement(query);
            pst.setInt(1, id);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                product = new Product(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getString("category"),
                    rs.getDouble("price"),
                    rs.getInt("quantity"),
                    rs.getString("image")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return product;
    }
    
    
    public List<Cart> getCartProducts(ArrayList<Cart> cartList) {
        List<Cart> products = new ArrayList<>();

        try {
            if (cartList.size() > 0) {
                for (Cart item : cartList) {
                    String query = "SELECT * FROM products WHERE id=?";
                    PreparedStatement pst = this.conn.prepareStatement(query);
                    pst.setInt(1, item.getId());
                    ResultSet rs = pst.executeQuery();

                    if (rs.next()) {
                        Cart cart = new Cart(item);
                        cart.setId(rs.getInt("id"));
                        cart.setName(rs.getString("name"));
                        cart.setCategory(rs.getString("category"));
                        cart.setPrice(rs.getDouble("price"));
                        cart.setImage(rs.getString("image"));
                        cart.setQuantity(item.getQuantity());

                        products.add(cart);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return products;
    }

    public double getTotalCartPrice(ArrayList<Cart> cartList) {
        double total = 0;

        try {
            for (Cart item : cartList) {
                String query = "SELECT price FROM products WHERE id=?";
                PreparedStatement pst = this.conn.prepareStatement(query);
                pst.setInt(1, item.getId());
                ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    total += rs.getDouble("price") * item.getQuantity();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return total;
    }

    public boolean saveProduct(Product p) {
        String sql = "INSERT INTO products(name, category, description, price, quantity, image) VALUES (?,?,?,?,?,?)";

        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, p.getName());
            pst.setString(2, p.getCategory());
            pst.setString(3, p.getDescription());
            pst.setDouble(4, p.getPrice());
            pst.setInt(5, p.getQuantity());
            pst.setString(6, p.getImage());

            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id=?";
        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, id);
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    


    // your other methods (getProductById, etc.)
}
