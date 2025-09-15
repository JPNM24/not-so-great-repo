package com.ecommerce.servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.ecommerce.utils.DBConnection;

public class OrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        // Check if user is logged in
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Start transaction
            
            // Get all items from cart
            String selectSql = "SELECT product_id FROM cart WHERE user_id = ?";
            pstmt = conn.prepareStatement(selectSql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            
            // Insert orders for each cart item
            String insertSql = "INSERT INTO orders (user_id, product_id) VALUES (?, ?)";
            PreparedStatement insertPstmt = conn.prepareStatement(insertSql);
            
            boolean hasItems = false;
            while (rs.next()) {
                hasItems = true;
                insertPstmt.setInt(1, userId);
                insertPstmt.setInt(2, rs.getInt("product_id"));
                insertPstmt.executeUpdate();
            }
            insertPstmt.close();
            
            if (hasItems) {
                // Clear the cart
                pstmt.close();
                String deleteSql = "DELETE FROM cart WHERE user_id = ?";
                pstmt = conn.prepareStatement(deleteSql);
                pstmt.setInt(1, userId);
                pstmt.executeUpdate();
                
                conn.commit(); // Commit transaction
                response.sendRedirect("orders.jsp");
            } else {
                conn.rollback();
                response.sendRedirect("cart.jsp");
            }
            
        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            response.sendRedirect("cart.jsp");
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (SQLException e) {
                e.printStackTrace();
            }
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            DBConnection.closeConnection(conn);
        }
    }
}