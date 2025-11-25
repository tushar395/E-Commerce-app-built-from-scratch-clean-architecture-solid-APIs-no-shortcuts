package com.tushar.dao;

import java.sql.*;
import java.util.*;
import com.tushar.model.Order;

public class OrderDao {
    private Connection conn;

    public OrderDao(Connection conn) {
        this.conn = conn;
    }

    // ADMIN – Fetch all orders
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();

        String sql = "SELECT o.*, p.name AS product_name, p.image AS product_image " +
                     "FROM orders o JOIN products p ON o.product_id = p.id " +
                     "ORDER BY o.order_id DESC";

        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setUserId(rs.getInt("user_id"));
                o.setProductId(rs.getInt("product_id"));
                o.setQuantity(rs.getInt("quantity"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setOrderDate(rs.getString("order_date"));
                o.setPaymentStatus(rs.getString("payment_status"));

                // NEW FIELDS
                o.setProductName(rs.getString("product_name"));
                o.setProductImage(rs.getString("product_image"));

                list.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Insert new order
    public boolean insertOrder(Order order) {
        String sql = "INSERT INTO orders (user_id, product_id, quantity, total_amount, payment_status, order_date) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, order.getUserId());
            pst.setInt(2, order.getProductId());
            pst.setInt(3, order.getQuantity());
            pst.setDouble(4, order.getTotalAmount());

            // ***** REAL FIX HERE *****
            String status = order.getPaymentStatus();
            if (status == null || status.trim().isEmpty()) {
                status = "Pending";     // or “Completed”
            }
            pst.setString(5, status);

            pst.setString(6, order.getOrderDate());

            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // USER – Fetch orders for logged-in user
    public List<Order> getOrdersByUser(int userId) {
        List<Order> list = new ArrayList<>();

        String sql = "SELECT o.*, p.name AS product_name, p.image AS product_image " +
                     "FROM orders o JOIN products p ON o.product_id = p.id " +
                     "WHERE o.user_id=? ORDER BY o.order_id DESC";

        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setUserId(rs.getInt("user_id"));
                o.setProductId(rs.getInt("product_id"));
                o.setQuantity(rs.getInt("quantity"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setOrderDate(rs.getString("order_date"));
                o.setPaymentStatus(rs.getString("payment_status"));

                o.setProductName(rs.getString("product_name"));
                o.setProductImage(rs.getString("product_image"));

                list.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Change status
    public boolean updateOrderStatus(int id, String status) {
        String sql = "UPDATE orders SET payment_status=? WHERE order_id=?";

        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, status);
            pst.setInt(2, id);
            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
 // Count all orders
    public int getTotalOrders() {
        String sql = "SELECT COUNT(*) FROM orders";
        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Count completed orders
    public int getCompletedOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE payment_status='Completed'";
        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Count pending orders
    public int getPendingOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE payment_status='Pending'";
        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Count cancelled orders
    public int getCancelledOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE payment_status='Cancelled'";
        try {
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

	public  void cancelOrder(int int1) {
		// TODO Auto-generated method stub
		
	}


	
}
