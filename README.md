# Simple E-Commerce Website Setup Instructions

This is a beginner-friendly Java web application using JSP, Servlets, and MySQL.

## Prerequisites

1. **Java JDK 8 or higher** - Download from Oracle website
2. **Apache Tomcat 9.x** - Download from https://tomcat.apache.org/
3. **MySQL Server** - Download from https://dev.mysql.com/downloads/
4. **MySQL Connector/J** - Download the JDBC driver from https://dev.mysql.com/downloads/connector/j/
5. **VS Code** - Download from https://code.visualstudio.com/

## VS Code Extensions to Install

1. **Extension Pack for Java** (includes Java Extension Pack)
2. **Tomcat for Java** by Wei Shen
3. **MySQL** by Weijan Chen (optional, for database management)

## Step-by-Step Setup Instructions

### 1. Database Setup

1. Start MySQL server
2. Open MySQL command line or MySQL Workbench
3. Run the SQL script `database_schema.sql` to create the database and tables:
   ```sql
   mysql -u root -p < database_schema.sql
   ```
4. Update the database password in `src/com/ecommerce/utils/DBConnection.java` (line 11)

### 2. Project Structure

Your project structure should look like this:
```
ecommerce/
├── src/
│   └── com/
│       └── ecommerce/
│           ├── servlets/
│           │   ├── LoginServlet.java
│           │   ├── SignupServlet.java
│           │   ├── CartServlet.java
│           │   ├── OrderServlet.java
│           │   └── LogoutServlet.java
│           └── utils/
│               └── DBConnection.java
├── webapp/
│   ├── WEB-INF/
│   │   └── web.xml
│   ├── index.jsp
│   ├── login.jsp
│   ├── signup.jsp
│   ├── cart.jsp
│   └── orders.jsp
├── database_schema.sql
└── README.md
```

### 3. Configure Tomcat in VS Code

1. Open VS Code and install the required extensions
2. Press `Ctrl+Shift+P` and search for "Tomcat: Add Tomcat Server"
3. Browse and select your Tomcat installation directory
4. The Tomcat server will appear in the Tomcat Servers view

### 4. Add MySQL Connector JAR

1. Create a `lib` folder inside `webapp/WEB-INF/`
2. Copy the MySQL Connector/J JAR file (e.g., `mysql-connector-java-8.0.33.jar`) to `webapp/WEB-INF/lib/`

### 5. Compile the Java Files

Open a terminal in VS Code and run:

```powershell
# Create a classes directory
New-Item -ItemType Directory -Path webapp\WEB-INF\classes -Force

# Compile all Java files
javac -cp "webapp\WEB-INF\lib\mysql-connector-java-*.jar;C:\path\to\tomcat\lib\servlet-api.jar" -d webapp\WEB-INF\classes src\com\ecommerce\utils\*.java src\com\ecommerce\servlets\*.java
```

Replace `C:\path\to\tomcat` with your actual Tomcat installation path.

### 6. Deploy to Tomcat

#### Method 1: Using VS Code Tomcat Extension
1. Right-click on the project folder in VS Code
2. Select "Run on Tomcat Server"
3. Choose your Tomcat server

#### Method 2: Manual Deployment
1. Create a WAR file or copy the entire project folder to Tomcat's `webapps` directory
2. Rename the folder to `ecommerce` (this will be your context path)
3. Start Tomcat by running `startup.bat` (Windows) or `startup.sh` (Linux/Mac) from Tomcat's `bin` directory

### 7. Access the Application

1. Open your web browser
2. Navigate to: `http://localhost:8080/ecommerce`
3. You should see the home page with the list of products

## Testing the Application

1. **Sign Up**: Click "Sign Up" and create a new account
2. **Login**: Use your credentials to log in
3. **Add to Cart**: Browse products and add them to your cart
4. **View Cart**: Check your cart and see the total
5. **Place Order**: Click "Place Order" to complete the purchase
6. **View Orders**: Check your order history in "My Orders"
7. **Logout**: Click logout to end your session

## Common Issues and Solutions

### Issue 1: Class Not Found Exception
- Make sure all Java files are compiled and the `.class` files are in `webapp/WEB-INF/classes`
- Verify the MySQL Connector JAR is in `webapp/WEB-INF/lib`

### Issue 2: Database Connection Failed
- Check if MySQL server is running
- Verify database credentials in `DBConnection.java`
- Ensure the database `simple_ecommerce` exists

### Issue 3: 404 Error
- Check if Tomcat is running on port 8080
- Verify the context path is correct (`/ecommerce`)
- Ensure `web.xml` is properly configured

### Issue 4: Compilation Errors
- Make sure you're using the correct classpath with servlet-api.jar and mysql-connector.jar
- Check Java version compatibility

## Project Features

- User registration and login with session management
- Product listing from database
- Shopping cart functionality
- Order placement and history
- Simple and clean UI with inline CSS
- JDBC for database connectivity
- No external frameworks - pure JSP/Servlet

## Notes for Students

- This is a basic implementation for learning purposes
- In production, you should:
  - Hash passwords (use BCrypt or similar)
  - Add input validation and sanitization
  - Implement proper error handling
  - Use connection pooling
  - Add CSRF protection
  - Use prepared statements consistently (already done in this project)

Happy Learning!