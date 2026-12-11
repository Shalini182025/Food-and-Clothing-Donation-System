<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.io.File"%>
<%@page import="org.apache.commons.io.FileUtils"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - User Registration</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
        body {
            background-color: #f7f7f7;
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
        }
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
}

        /* Navbar Styling */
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
        
        /* Form Styling */
        .registration-form {
            background: #fff;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 40px;
            max-width: 700px;
            margin: 0 auto;
        }

        .registration-form h3 {
            color: #2c3e50;
            font-weight: bold;
            margin-bottom: 20px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            font-weight: bold;
            color: #34495e;
        }

        .form-control {
            padding: 10px;
            font-size: 1em;
            border-radius: 4px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: #16a085;
            background-color: #fafafa;
        }

        .submit-btn {
            background-color: #16a085;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 1.1em;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .submit-btn:hover {
            background-color: #1abc9c;
        }
        
        .text-center {
            text-align: center;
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

    <%
        Integer id = (Integer) session.getAttribute("U_Id");
        String name = (String) session.getAttribute("User");
        if (id != null && name != null) {
            try {
                DbConnection db = new DbConnection();
                ResultSet ts = db.Select("SELECT * FROM orphanage_reg WHERE s_no='" + id + "' AND fname='" + name + "' ");
                if (ts.next()) {
                    String fname = ts.getString("fname");
                    String mobile = ts.getString("num");
                    String email = ts.getString("Mailid");
                    String address = ts.getString("add");
    %>
    <div class="registration-form">
     
        <form action="hotel_reqorphnage" enctype="multipart/form-data" method="post">
               <%
                DbConnection db1 = new DbConnection();
                String id1 = request.getParameter("ID");
                ResultSet rs1 = db1.Select("SELECT * FROM hotelfood_upload WHERE ID='" + id1 + "'");
                while (rs1.next()) {
            %>
            <div class="registration-form">
        <h3>Book Food</h3>
        <form action="hotel_reqorphnage" enctype="multipart/form-data" method="post">
           
            <div class="form-group">
                <label for="ID">ID</label>
                <input type="text" class="form-control" name="ID" id="ID" value="<%=rs1.getInt("ID")%>" readonly>
            </div>
            <div class="form-group">
                <label for="f_name">Hotel Name</label>
                <input type="text" class="form-control" name="h_name" value="<%=rs1.getString("h_name")%>" readonly>
            </div>
            <div class="form-group">
                <label for="Mail_id">Hotel Email</label>
                <input type="text" class="form-control" name="Mail_id" value="<%=rs1.getString("Mail_id")%>" readonly>
            </div>
            <div class="form-group">
                <label for="number">Hotel Number</label>
                <input type="text" class="form-control" name="number" value="<%=rs1.getString("number")%>" readonly>
            </div>
            <div class="form-group">
                <label for="loc1">Hotel Location</label>
                <input type="text" class="form-control" name="loc1" value="<%=rs1.getString("loc1")%>" readonly>
            </div>
            <div class="form-group">
                <label for="loc1">Hotel Latitude</label>
                <input type="text" class="form-control" name="lat" value="<%=rs1.getString("lat")%>" readonly>
            </div>
            <div class="form-group">
                <label for="loc1">Hotel longitude</label>
                <input type="text" class="form-control" name="lan" value="<%=rs1.getString("lan")%>" readonly>
            </div>
            <div class="form-group">
                <label for="food_image">Food Type</label>
                    <input type="text" class="form-control" name="FTYPE" value="<%=rs1.getString("FTYPE")%>" readonly>
            </div>
            
             <div class="form-group">
                <label for="loc1">Food Item </label>
                <input type="text" class="form-control" name="fitem" value="<%=rs1.getString("fitem")%>" readonly>
            </div>
             <div class="form-group">
                <label for="Orphanage">Orphanage Name</label>
                <input type="text" class="form-control" name="fname" value="<%=ts.getString("fname")%>" readonly>
            </div>
             <div class="form-group">
                <label for="loc1">Orphanage number </label>
                <input type="text" class="form-control" name="num" value="<%=ts.getString("num")%>" readonly>
            </div>
             <div class="form-group">
                <label for="loc1">Orphanage Mail </label>
                <input type="text" class="form-control" name="Mailid" value="<%=ts.getString("Mailid")%>" readonly>
            </div>
             <div class="form-group">
                <label for="loc1">Orphanage address </label>
                <input type="text" class="form-control" name="add" value="<%=ts.getString("add")%>" readonly>
                <input type="hidden" class="form-control" name="orphan_lat" value="<%=ts.getString("lat")%>" readonly>
                <input type="hidden" class="form-control" name="orphan_lan" value="<%=ts.getString("lan")%>" readonly>
            </div>
            <%
                }
            %>
            <button type="submit" class="submit-btn">Request</button>
        </form>
            
    </div>

    <% 
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>

    <!-- Footer -->
   
    <!-- JS Libraries -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
