<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - Simple E-Commerce</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-container { width: 300px; margin: 50px auto; padding: 20px; border: 1px solid #ddd; }
        input[type="text"], input[type="email"], input[type="password"] { width: 100%; padding: 8px; margin: 5px 0 15px 0; box-sizing: border-box; }
        input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px; width: 100%; border: none; cursor: pointer; }
        .error { color: red; margin: 10px 0; }
        .success { color: green; margin: 10px 0; }
        .link { text-align: center; margin-top: 15px; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Sign Up</h2>
        
        <% if (request.getParameter("error") != null) { %>
            <div class="error">Email already exists!</div>
        <% } %>
        
        <% if (request.getParameter("success") != null) { %>
            <div class="success">Registration successful! Please login.</div>
        <% } %>
        
        <form action="SignupServlet" method="post">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            
            <input type="submit" value="Sign Up">
        </form>
        
        <div class="link">
            <p>Already have an account? <a href="login.jsp">Login here</a></p>
            <p><a href="index.jsp">Back to Home</a></p>
        </div>
    </div>
</body>
</html>