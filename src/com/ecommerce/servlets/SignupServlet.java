package com.ecommerce.servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.ecommerce.utils.DBConnection;

public class SignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, password);
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                // Registration successful
                response.sendRedirect("signup.jsp?success=1");
            } else {
                response.sendRedirect("signup.jsp?error=1");
            }
            
        } catch (SQLException e) {
            // Check if it's a duplicate email error
            if (e.getMessage().contains("Duplicate entry")) {
                response.sendRedirect("signup.jsp?error=1");
            } else {
                e.printStackTrace();
                response.sendRedirect("signup.jsp?error=1");
            }
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            DBConnection.closeConnection(conn);
        }
    }
}