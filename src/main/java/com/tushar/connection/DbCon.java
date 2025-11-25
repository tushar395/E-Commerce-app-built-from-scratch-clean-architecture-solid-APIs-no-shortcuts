package com.tushar.connection;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbCon {

    private static Connection connection = null;

    public static Connection getConnection() {
        try {
            if (connection == null) {
                Class.forName("com.mysql.cj.jdbc.Driver");

                connection = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/E_Commerce_Shopping_cart",
                    "root",
                    "Root@123"
                );

                System.out.println("Connected Successfully");
            }
        } 
        catch (Exception e) {
            e.printStackTrace();
        }

        return connection; 
    }
}
