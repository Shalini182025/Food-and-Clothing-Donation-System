<%@ page import="Connection.DbConnection" %>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - User Registration</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
       body {
           background-color: #eaf7ea;
           color: #333;
           font-family: Arial, sans-serif;
        }
        /* Navbar */

        /* Navbar */
            .navbar {
    background: rgba(0, 0, 0, 0.6); /* Semi-transparent background */
    padding: 15px 30px;
    transition: all 0.3s ease-in-out;
}
.navbar-brand img {
    height: 50px;
}
.navbar-nav .nav-item {
    margin: 0 20px; /* Increased spacing */
}
.navbar-nav .nav-link {
    font-size: 18px;
    color: #fff;
    transition: 0.3s;
}
.navbar-nav .nav-item .nav-link:hover {
    color: #f0c14b;
}
.navbar-nav .nav-item .nav-link.active {
    background-color: #f0c14b;
    color: white;
    font-weight: bold;
    border-radius: 5px;
    padding: 10px 15px;
}
        a{
    color: white;
}
           /* Custom Styles */
        .active {
            background-color: #f0c14b !important;
            color: #333 !important;
        }
                a{
    color: white;
}
        .navbar-dark .navbar-nav .nav-link {
  color: rgb(249, 239, 239);
  
}
        /* Hero Section */
        .hero-section {
            text-align: center;
            padding: 80px 20px;
            background: rgba(0, 0, 0, 0.6);
            color: #fff;
            margin-top: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        .hero-section h1 {
            font-size: 3.5em;
            font-weight: bold;
        }
        .cta-button {
            font-size: 1.3em;
            padding: 12px 35px;
            background-color: #f0c14b;
            color: #333;
            border: none;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        .cta-button:hover {
            background-color: #e68a00;
            cursor: pointer;
        }
        
        /* Registration Form */
        .registration-form {
            margin-top: 50px;
            padding: 30px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin-bottom: 8%;
        }
        
        .registration-form h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
        }
        
        .footer {
            background-color: #2c3e50;
            color: white;
            padding: 10px;
            text-align: center;
            position: fixed;
            bottom: 0;
            width: 100%;
        }
    </style>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            color: #333;
        }
        h1 {
            color: #4CAF50;
            text-align: center;
            margin-top: 20px;
        }
        table {
            width: 90%;
            margin: 30px auto;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        th, td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        td {
            background-color: #f9f9f9;
        }
        a {
            color: #007BFF;
            text-decoration: none;
       
        }
        a:hover {
            text-decoration: underline;
        }
        .table-container {
            overflow-x: auto;
        }
    </style>
</head>
<body>
    <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>
    <!-- Navbar -->
   <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Admin Dashboard
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link" href="admin_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="approvalDropdown" role="button" data-toggle="dropdown">Approval</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="USER_req.jsp">Donor Approval</a>
                                <a class="dropdown-item" href="hotel_req.jsp">Hotel Approval</a>
                            <a class="dropdown-item" href="ORPHANAGE_req.jsp">Orphanage Approvals</a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link active dropdown-toggle" href="#" id="requestDropdown" role="button" data-toggle="dropdown">Orphan Requests</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_req.jsp">Orphan Req Donor Food</a>
                            <a class="dropdown-item" href="View_Clothes_Req.jsp">Orphan Req Clothes</a>
                            <a class="dropdown-item" href="viewhotel_req.jsp">Orphan Req Hotel Food</a>
                            
                        </div>
                    </li>
                   
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
    
    <%
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        // Set up database connection
        Class.forName("com.mysql.jdbc.Driver");
        conn = DbConnection.openConnection();
        stmt = conn.createStatement();
        
        // Query to fetch hotel food details
        String query = "SELECT * FROM user_req_clothes";
        rs = stmt.executeQuery(query);
        
%>

    <h1>Orphanage Requested Clothes Details</h1>

    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>Request ID</th>
                    <th>Donor Name</th>
                    <th>Donor Number</th>
                    <th>Donor Address</th>
                    <th>Donor Mail_Id</th>
                    <th>Clothes Type</th>
                    <th>Gender</th>
                    <th>Orphanage Name</th>
                    <th>Orphanage Number</th>
                    <th>Orphanage Address</th>
                     <th>Allocate Delivery Person</th>
                     <th>Delivery Status</th>
                  
                </tr>
            </thead>
            <tbody>
                <%
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getString("URC") %></td>
                    <td><%= rs.getString("D_Name") %></td>
                    <td><%= rs.getString("number") %></td>
                    <td><%= rs.getString("address") %></td>
                    <td><%= rs.getString("donor_mail") %></td>
                    <td><%= rs.getString("Clothe_Type") %></td>
                    <td><%= rs.getString("Gender") %></td>
                    <td><%= rs.getString("Orph_Name") %></td>
                     <td><%= rs.getString("Orph_Number") %></td>
                      <td><%= rs.getString("Orph_Address") %></td>
                    
            
        
    <!-- Delivery Status Column -->
   <td>
    <%
        String status = rs.getString("sts");  // allocation status (YES/NO)

        if ("NO".equalsIgnoreCase(status)) {
    %>
        <a href="allocate_deliveryclothes.jsp?SID=<%= rs.getString("URC") %>">Allocate</a>
    <%
        } else {
    %>
        <span style="color: blue; font-weight: bold;">Allocated</span>
    <%
        }
    %>
</td>

<!-- Delivery Status Column -->
<td>
    <%
        String statusAlloc = rs.getString("sts"); // reuse allocation status
        String delivery_status = rs.getString("delivery_status"); // delivery status

        if ("NO".equalsIgnoreCase(statusAlloc)) {
            // Not allocated yet
    %>
            <span style="color: gray; font-weight: bold;">Not Allocated</span>
    <%
        } else {
            // Already allocated → check delivery status
            if ("NO".equalsIgnoreCase(delivery_status)) {
    %>
                <span style="color: red; font-weight: bold;">Pending</span>
    <%
            } else {
    %>
                <span style="color: green; font-weight: bold;">Delivered</span>
    <%
            }
        }
    %>
</td>
</tr>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>



<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (stmt != null) try { stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>
    

    <!-- JavaScript and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>