<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.io.File"%>
<%@page import="org.apache.commons.io.FileUtils"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
 <!-- Add this import for Base64 encoding -->
 
 <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - User Registration</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <!-- jQuery (necessary for Bootstrap's JavaScript plugins) -->
<!-- <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script> -->

<!-- Bootstrap JavaScript -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

   <style>
        body {
            background-color: #f9f9f9;
            color: #333;
            font-family: 'Arial', sans-serif;
        }
        .navbar {
            background-color: #333;
        }
        .navbar-brand img {
            height: 50px;
        }
        .navbar-nav .nav-item .nav-link.active {
            background-color: #f0c14b;
            color: white; 
            font-weight: bold;
            border-radius: 5px;
        }
         .navbar-dark .navbar-nav .nav-link{
    color:#fff;
}
        .navbar-nav .nav-item .nav-link {
            font-size: 1.2em;
        }
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
}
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
            text-transform: uppercase;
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
        .donation-process {
            padding: 50px 20px;
            background-color: #ffffff;
            margin-top: 50px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .donation-process h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
        }
.donation-process img {
    width: 100%; /* Ensures the image scales properly with the container */
    max-width: 500px; /* Sets a maximum width to avoid overly large images */
    height: auto; /* Maintains aspect ratio */
    border-radius: 8px;
    margin-bottom: 20px;
    transition: transform 0.3s ease-in-out;
    object-fit: cover; /* Ensures the image fills the space nicely */
}

        .donation-process img:hover {
            transform: scale(1.05);
        }
        .dashboard-section {
            margin-top: 50px;
        }
        .dashboard-card {
            margin-bottom: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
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
        
        /* Registration Table */
        .registration-form {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 40px;
        }

        .registration-form h3 {
            color: #2c3e50;
            font-weight: bold;
            margin-bottom: 20px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #34495e;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        
        /* Footer Styling */
        .footer {
            background-color: #34495e;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            bottom: 0;
            width: 100%;
        }

        /* General table styling */
    table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #34495e;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        

        /* Responsive design for small devices */
        @media (max-width: 768px) {
            .hero-section {
                padding: 40px 20px;
            }
            .cta-button {
                font-size: 1.1em;
                padding: 10px 25px;
            }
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
               
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link" href="Orphanage_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link active dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Items</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_extrafood.jsp">Donor Food Details</a>
                             <a class="dropdown-item" href="view_extrafood.jsp">Hotel Food Details</a>
                             <a class="dropdown-item" href="view_clothes.jsp">Donor Cloth Details</a>
                        </div>
                    </li>
                     <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Add Review</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="review_user.jsp">Donor Food Review</a>
                             <a class="dropdown-item" href="review_usercloth.jsp">Donor Cloth Review</a>
                            <a class="dropdown-item" href="review_hotel.jsp">Hotel Review</a>
                        </div>
                    </li>
                     <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Accounts</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="Orphanage_Add_Account.jsp">Add Accounts</a>
                             <a class="dropdown-item" href="Orphan_View_Account.jsp">View Accounts</a>
                           
                        </div>
                    </li>
                    
                    <li class="nav-item "><a class="nav-link" href="requested_details.jsp">QR</a></li>
                    <li class="nav-item "><a class="nav-link" href="orphan_request.jsp">Requests</a></li>
                    <li class="nav-item "><a class="nav-link" href="view_orphanage_reqs.jsp">View Req</a></li>
                        <li class="nav-item "><a class="nav-link" href="orphan_query.jsp">Query</a></li> 
                         <li class="nav-item">
                        <a class="nav-link" href="index.jsp">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>



    <!-- Hero Section -->
    <div class="container">
        <div class="hero-section">
            <h1>CONNECT & CARE</h1>
            <p>Join us in reducing food wastage and promoting sustainable practices.</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>

    <!-- Admin Verification Table -->
   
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
        String query = "SELECT * FROM food_upload WHERE sts = 'NO'";
        rs = stmt.executeQuery(query);
%>



<title>  Hotel Food Details </title>  </center>
   
</head>
<body>
     <div class="">
        <section class="stats-count py-lg-4 py-md-3 py-sm-3 py-3">
            <div class="text-center">
<center> <h1>UPLOADED DONOR FOOD DETAILS</h1> </center>
    <table>
          <thead>
        <tr>
            
            <th>DONOR NAME</th>
            <th>CONTACT NUMBER</th>
            <th>LOACTION</th>
            <th>FOOD TYPE</th>
            <th>FOOD TYPE</th>
            <th>FOOD IMAGE</th>
            <th>EXPIRED DATE</th>
            
            <th>REQUESTS</th>
        </tr>
        <%
            while (rs.next()) {
                String status2=rs.getString("status2");
        %>
        <tr>
            
            <td><%= rs.getString("f_name") %></td>
            <td><%= rs.getString("number") %></td>
            <td><%= rs.getString("loc1") %></td>
            <td><%= rs.getString("FTYPE") %></td>
            
            <td><%= rs.getString("fitem") %></td>
         
            <td><img src="servlet_6.jsp?name=<%=rs.getInt("S_no")%> " style="width: 250px; height: 120px;"></td> 
            
              <td><%= rs.getString("expiry_datetime") %></td>
            <td>
<%
    if ("expired".equalsIgnoreCase(status2)) {
%>
        <span style="color:red; font-weight:bold;">EXPIRED</span>
<%
    } else {
%>
       <a href="user_reqorphnage.jsp?S_no=<%=rs.getInt("S_no")%>">REQUEST FOOD</a>
<%
    }
%>
</td>
          </thead>
        </tr>
         <input type="hidden" name="Mail_id" value="<%= rs.getString("Mail_id") %>" readonly>
          <input type="hidden" name="lat" value="<%= rs.getString("lat") %>" readonly>
          <input type="hidden" name="lan" value="<%= rs.getString("lan") %>" readonly>
           <input type="hidden" name="num" value="<%= rs.getString("number") %>" readonly>
             
        <%
            }
        %>
    </table>
    <br>
  

<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (stmt != null) try { stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

    <!-- Footer -->
   

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    
    <script>
        // Display an alert when the 'Get Started' button is clicked
        function displayAlert() {
            alert("Let's work together to reduce food waste!");
        }
    </script>
</body>
</html>
