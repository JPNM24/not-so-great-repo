<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.utils.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Simple E-Commerce - Home</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .header { background-color: #f0f0f0; padding: 10px; margin-bottom: 20px; }
        .product { border: 1px solid #ddd; padding: 10px; margin: 10px 0; }
        .product button { background-color: #4CAF50; color: white; padding: 5px 10px; border: none; cursor: pointer; }
        .nav { margin-bottom: 20px; }
        .nav a { margin-right: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Welcome to Simple E-Commerce</h1>
    </div>
    
    <div class="nav">
        <% if (session.getAttribute("userId") != null) { %>
            Welcome, <%= session.getAttribute("userName") %>!
            <a href="cart.jsp">My Cart</a>
            <a href="orders.jsp">My Orders</a>
            <a href="LogoutServlet">Logout</a>
        <% } else { %>
            <a href="login.jsp">Login</a>
            <a href="signup.jsp">Sign Up</a>
        <% } %>
    </div>
    
    <h2>Our Products</h2>
    
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM products";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            
            while (rs.next()) {
                int productId = rs.getInt("id");
                String productName = rs.getString("name");
                double price = rs.getDouble("price");
    %>
                <div class="product">
                    <h3><%= productName %></h3>
                    <p>Price: $<%= price %></p>
                    <% if (session.getAttribute("userId") != null) { %>
                        <form action="CartServlet" method="post" style="display: inline;">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="productId" value="<%= productId %>">
                            <button type="submit">Add to Cart</button>
                        </form>
                    <% } else { %>
                        <p style="color: #666;">Please login to add to cart</p>
                    <% } %>
                </div>
    <%
            }
        } catch (Exception e) {
            out.println("<p style='color: red;'>Error: " + e.getMessage() + "</p>");
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            DBConnection.closeConnection(conn);
        }
    %>
</body>
</html>