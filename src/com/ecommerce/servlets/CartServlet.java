package com.ecommerce.servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.ecommerce.utils.DBConnection;

public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        // Check if user is logged in
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addToCart(request, response, userId);
        } else if ("remove".equals(action)) {
            removeFromCart(request, response);
        }
    }
    
    private void addToCart(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            
            // Check if product already exists in cart
            String checkSql = "SELECT id, quantity FROM cart WHERE user_id = ? AND product_id = ?";
            pstmt = conn.prepareStatement(checkSql);
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // Update quantity
                int cartId = rs.getInt("id");
                int currentQuantity = rs.getInt("quantity");
                
                pstmt.close();
                String updateSql = "UPDATE cart SET quantity = ? WHERE id = ?";
                pstmt = conn.prepareStatement(updateSql);
                pstmt.setInt(1, currentQuantity + 1);
                pstmt.setInt(2, cartId);
                pstmt.executeUpdate();
            } else {
                // Insert new cart item
                pstmt.close();
                String insertSql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, 1)";
                pstmt = conn.prepareStatement(insertSql);
                pstmt.setInt(1, userId);
                pstmt.setInt(2, productId);
                pstmt.executeUpdate();
            }
            
            response.sendRedirect("index.jsp");
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp");
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            DBConnection.closeConnection(conn);
        }
    }
    
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int cartId = Integer.parseInt(request.getParameter("cartId"));
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "DELETE FROM cart WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, cartId);
            pstmt.executeUpdate();
            
            response.sendRedirect("cart.jsp");
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp");
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            DBConnection.closeConnection(conn);
        }
    }
}