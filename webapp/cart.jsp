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
    <title>My Cart - Simple E-Commerce</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .header { background-color: #f0f0f0; padding: 10px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .total { font-weight: bold; font-size: 18px; margin: 20px 0; }
        button { background-color: #4CAF50; color: white; padding: 8px 15px; border: none; cursor: pointer; margin: 5px; }
        .remove-btn { background-color: #f44336; }
        .nav { margin-bottom: 20px; }
        .nav a { margin-right: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>My Shopping Cart</h1>
    </div>
    
    <div class="nav">
        <a href="index.jsp">Continue Shopping</a>
        <a href="orders.jsp">My Orders</a>
        <a href="LogoutServlet">Logout</a>
    </div>
    
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        double total = 0;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT c.id, c.quantity, p.id as product_id, p.name, p.price " +
                        "FROM cart c JOIN products p ON c.product_id = p.id " +
                        "WHERE c.user_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            
            if (!rs.isBeforeFirst()) {
    %>
                <p>Your cart is empty!</p>
    <%
            } else {
    %>
                <table>
                    <tr>
                        <th>Product Name</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                        <th>Action</th>
                    </tr>
    <%
                while (rs.next()) {
                    int cartId = rs.getInt("id");
                    int productId = rs.getInt("product_id");
                    String productName = rs.getString("name");
                    double price = rs.getDouble("price");
                    int quantity = rs.getInt("quantity");
                    double subtotal = price * quantity;
                    total += subtotal;
    %>
                    <tr>
                        <td><%= productName %></td>
                        <td>$<%= price %></td>
                        <td><%= quantity %></td>
                        <td>$<%= subtotal %></td>
                        <td>
                            <form action="CartServlet" method="post" style="display: inline;">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="cartId" value="<%= cartId %>">
                                <button type="submit" class="remove-btn">Remove</button>
                            </form>
                        </td>
                    </tr>
    <%
                }
    %>
                </table>
                <div class="total">Total: $<%= total %></div>
                <form action="OrderServlet" method="post">
                    <button type="submit">Place Order</button>
                </form>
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