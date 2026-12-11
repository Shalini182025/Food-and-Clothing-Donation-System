<%@page import="Connection.DbConnection"%>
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
    
    <style>
  
        h3 {
            color: #0164F9;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .table {
            margin-top: 30px;
            background-color: white;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .table th, .table td {
            text-align: center;
            padding: 10px;
        }

        .table input[type="text"] {
            width: 100%;
            padding: 5px;
        }

        .btn-primary {
            background-color: #0164F9;
            border-color: #0164F9;
        }

        .btn-primary:hover {
            background-color: #014c9f;
            border-color: #014c9f;
        }

        select {
            width: 100%;
            padding: 5px;
        }

        .form-control {
            margin-bottom: 10px;
        }

        .form-group label {
            font-weight: bold;
        }

        .container {
            max-width: 800px;
            margin-top: 50px;
        }

        .form-group select {
            background-color: #f1f1f1;
        }
    </style>
</head>
 <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
<body>
    <!-- Navbar -->
<nav class="navbar navbar-expand-md navbar-dark bg-dark">
    <div class="container-fluid"> <!-- Changed container to container-fluid -->
        <a class="navbar-brand" href="#">
            <img src="IMAGES/LOGO.jpg" alt="Logo" height="50"> Admin Dashboard
        </a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="admin_home.jsp">Home</a></li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="approvalDropdown" role="button" data-toggle="dropdown">Approval</a>
                    <div class="dropdown-menu">
                        <a class="dropdown-item" href="USER_req.jsp">User Approval</a>
                        <a class="dropdown-item" href="hotel_req.jsp">Hotel Approval</a>
                        <a class="dropdown-item" href="ORPHANAGE_req.jsp">Orphanage Approvals</a>
                    </div>
                </li>
                <li class="nav-item dropdown active">
                    <a class="nav-link dropdown-toggle" href="#" id="requestDropdown" role="button" data-toggle="dropdown">Requests</a>
                    <div class="dropdown-menu">
                        <a class="dropdown-item " href="viewuser_req.jsp">User Requests</a>
                        <a class="dropdown-item active" href="viewhotel_req.jsp">Hotel Requests</a>
                    </div>
                </li>
                <li class="nav-item"><a class="nav-link" href="add_deliveryperson.jsp">Add Delivery Person</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

        <div class="container">
        <form action="allocate_deliveryhotel" enctype="multipart/form-data" method="post">
            <center><h3>ALLOCATE DETAILS</h3></center>
            <table class="table table-bordered"> 
        <br>
        
                        <%
      DbConnection db = new DbConnection();
        String UID=request.getParameter("UID");
                    String query = "SELECT * FROM hotel_reqorphnage WHERE UID='" + UID + "' ";
ResultSet rs1 = db.Select(query);

                    while(rs1.next()) {
                                           %> 
       
         <!--
         
         -->
       <tr><td>ID</td><td><input type="text" name="UID" id="ID" value="<%= rs1.getInt("UID") %>" readonly></td></tr>
            <tr><td>HOTEL NAME</td><td><input type="text" name="h_name" value="<%= rs1.getString("h_name") %>" id="fess" readonly></td></tr>
           <input type="hidden" name="Mail_id" value="<%= rs1.getString("Mail_id") %>" id="location" readonly>
            <tr><td>HOTEL NUMBER</td><td><input type="text" name="number" value="<%= rs1.getString("number") %>" id="A_Name" readonly></td></tr>
            <tr><td>HOTEL LOCATION</td><td><input type="text" name="loc1" value="<%= rs1.getString("loc1") %>" id="username" readonly></td></tr>
            <input type="hidden" name="lat" value="<%= rs1.getString("lat") %>" id="mobile" readonly>
            <input type="hidden" name="lan" value="<%= rs1.getString("lan") %>" id="hh" readonly
            <tr><td>FOOD TYPE</td><td><input type="text" name="FTYPE" value="<%= rs1.getString("FTYPE") %>" id="address" readonly></td></tr>
            <tr><td>FOOD ITEM</td><td><input type="text" name="fitem" value="<%= rs1.getString("fitem") %>" id="address" readonly></td></tr>
            <tr><td>ORPHANAGE NAME</td><td><input type="text" name="fname" value="<%= rs1.getString("fname") %>" id="address" readonly></td></tr>
            <tr><td>ORPHANAGE NUMBER</td><td><input type="text" name="num" value="<%= rs1.getString("num") %>" id="address" readonly></td></tr>
            <tr><td>ORPHANAGE MAILID</td><td><input type="text" name="Mailid" value="<%= rs1.getString("Mailid") %>" id="address" readonly></td></tr>
            <tr><td>ORPHANAGE ADDRESS</td><td><input type="text" name="add" value="<%= rs1.getString("add") %>" id="address" readonly></td></tr>
            <tr><td>ROUTE 1</td><td><input type="text" name="route1"  id="address" required></td></tr>
            <tr><td>ROUTE 2</td><td><input type="text" name="route2"  id="address" required></td></tr>
           
        <%
                                        }

                                        %>
                                        
                                         <tr>
                <td><label><b>DELIVERY PERSON NAME:</b></label></td>
                <td>
                       <select class="form-control" name="dname">
                        <option value="">Select Delivery Person Name</option>
                        <%
                            ResultSet ts = db.Select("SELECT * FROM add_deliveryperson");
                            while (ts.next()) {
                        %>
                        <option value="<%= ts.getString("dname") %>"><%= ts.getString("dname") %></option>
                        <%
                            }
                            ts.close(); // Close the result set
                        %>
                    </select>
                </td>
            </tr>
            <tr>
                <td><label><b>DELIVERY PERSON MAIL</b></label></td>
                <td>
                    <select class="form-control" name="mail">
                        <option value="">Select Delivery Person Mail</option>
                        <%
                            ResultSet ts1 = db.Select("SELECT * FROM add_deliveryperson");
                            while (ts1.next()) {
                        %>
                        <option value="<%= ts1.getString("mail") %>"><%= ts1.getString("mail") %></option>
                        <%
                            }
                            ts1.close(); // Close the result set
                        %>
                    </select>
                </td>
            </tr>
        </table>
        <br>
        <center><input type="submit" value="ALLOCATE" class="btn btn-primary"></center>
    </form>

    <!-- JavaScript and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
