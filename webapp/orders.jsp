<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.utils.DBConnection" %>
<%
    // Check if user is logged in
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int userId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders - Simple E-Commerce</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .header { background-color: #f0f0f0; padding: 10px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .nav { margin-bottom: 20px; }
        .nav a { margin-right: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>My Orders</h1>
    </div>
    
    <div class="nav">
        <a href="index.jsp">Continue Shopping</a>
        <a href="cart.jsp">My Cart</a>
        <a href="LogoutServlet">Logout</a>
    </div>
    
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT o.id, o.order_date, p.name, p.price " +
                        "FROM orders o JOIN products p ON o.product_id = p.id " +
                        "WHERE o.user_id = ? ORDER BY o.order_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            
            if (!rs.isBeforeFirst()) {
    %>
                <p>You haven't placed any orders yet!</p>
    <%
            } else {
    %>
                <table>
                    <tr>
                        <th>Order ID</th>
                        <th>Product Name</th>
                        <th>Price</th>
                        <th>Order Date</th>
                    </tr>
    <%
                while (rs.next()) {
                    int orderId = rs.getInt("id");
                    String productName = rs.getString("name");
                    double price = rs.getDouble("price");
                    Timestamp orderDate = rs.getTimestamp("order_date");
    %>
                    <tr>
                        <td>#<%= orderId %></td>
                        <td><%= productName %></td>
                        <td>$<%= price %></td>
                        <td><%= orderDate %></td>
                    </tr>
    <%
                }
    %>
                </table>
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