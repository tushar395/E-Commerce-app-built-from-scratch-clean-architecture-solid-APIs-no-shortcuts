package com.tushar.dao;

import java.sql.*;

public class PaymentDao {
    private Connection conn;

    public PaymentDao(Connection conn) {
        this.conn = conn;
    }

    public boolean savePayment(int orderId, String holder, String card, String expiry, String cvv) {
        String query = "INSERT INTO payments (order_id, card_holder, card_number, expiry, cvv) VALUES (?, ?, ?, ?, ?)";
        
        try {
            PreparedStatement pst = conn.prepareStatement(query);
            pst.setInt(1, orderId);
            pst.setString(2, holder);
            pst.setString(3, card);
            pst.setString(4, expiry);
            pst.setString(5, cvv);

            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
