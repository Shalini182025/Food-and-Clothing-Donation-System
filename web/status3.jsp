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
    

    <style>
        body {
            background-color: #f0f2f5;
            font-family: Arial, sans-serif;
        }

        .navbar {
            margin-bottom: 20px;
        }

        .booking-card {
            max-width: 900px;
            margin: 20px auto;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            background: #ffffff;
            border: 1px solid #e3e3e3;
        }

        .booking-card h4 {
            color: #007BFF;
            font-weight: bold;
            margin-bottom: 20px;
            font-size: 1.5rem;
        }

        .booking-detail {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            font-size: 1rem;
            color: #495057;
        }

        .booking-detail span {
            font-weight: 500;
        }

        .form-check {
            margin-top: 15px;
        }

        .form-submit {
            text-align: center;
            margin-top: 25px;
        }

        .form-submit input[type="submit"] {
            background-color: #007BFF;
            color: #fff;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .form-submit input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .form-group label {
            font-weight: bold;
            color: #333;
        }

        .custom-control-label {
            font-size: 1.1rem;
            font-weight: 600;
            padding: 8px 15px;
            border-radius: 20px;
            transition: background-color 0.3s ease;
        }

        .custom-control-label:hover {
            background-color: #007BFF;
            color: white;
        }

        .custom-control-input:checked ~ .custom-control-label {
            background-color: #007BFF;
            color: white;
        }

        .status-label {
            font-size: 1rem;
            color: #495057;
        }

      .d-flex {
    display: flex; /* Ensures horizontal alignment */
    justify-content: start; /* Align the items to the start */
    gap: 15px; /* Adds spacing between the radio buttons */
}

.custom-control {
    margin-right: 10px; /* Optional for additional spacing between the items */
}


        .text-primary {
            color: #007BFF !important;
        }

        /* Responsive Design for smaller screens */
        @media (max-width: 768px) {
            .booking-card {
                padding: 15px;
            }

            .form-submit input[type="submit"] {
                width: 100%;
            }

            .booking-card h4 {
                font-size: 1.2rem;
            }
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Food Waste Mgmt
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item active"><a class="nav-link " href="delivery_home.jsp">Home</a></li>
                       <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Assigned Deliveries</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item " href="viewuser_allocatefood.jsp">User ALLOCATED</a>
                            <a class="dropdown-item active" href="viewhotel_allocatefood.jsp">Hotel ALLOCATED</a>
                        </div>
                    </li>                    <li class="nav-item">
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
    <div class="">
        <section class="stats-count py-lg-4 py-md-3 py-sm-3 py-3">
            <div class="text-center">
    
    

        <%
            Integer id = (Integer) session.getAttribute("U_Id");
            String name = (String) session.getAttribute("User");
            if (id != null && name != null) {
                try {
                    DbConnection db = new DbConnection();
                    ResultSet rs = db.Select("select * from add_deliveryperson where ID='" + id + "' and mail='" + name + "'");
                    if (rs.next()) {
                        String userName = rs.getString("mail");
        
            String Bid = request.getParameter("BID");
            String query = "SELECT * FROM allocate_deliveryhotel WHERE BID='" + Bid + "' and mail='" + name + "'";
            ResultSet rs1 = db.Select(query);
            
   while (rs1.next()) {

        %>
        
            <div class="booking-card">
            <h4>Booking ID: <%= rs1.getInt("BID") %></h4>
            <div class="booking-detail">
                <span>Hotel Name:</span> <span><%= rs1.getString("h_name") %></span>
            </div>
            <div class="booking-detail">
                <span>Hotel Email:</span> <span><%= rs1.getString("Mail_id") %></span>
            </div>
            <div class="booking-detail">
                <span> Hotel Phone Number:</span> <span><%= rs1.getString("number") %></span>
            </div>
            <div class="booking-detail">
                <span>Location:</span> <span><%= rs1.getString("loc1") %></span>
            </div>
            <div class="booking-detail">
                <span>Latitude:</span> <span><%= rs1.getString("lat") %></span>
            </div>
            <div class="booking-detail">
                <span>Longitude:</span> <span><%= rs1.getString("lan") %></span>
            </div>
            <div class="booking-detail">
                <span>Food Type:</span> <span><%= rs1.getString("FTYPE") %></span>
            </div>
            <div class="booking-detail">
                <span>Orphanage Name:</span> <span><%= rs1.getString("fname") %></span>
            </div>
             <div class="booking-detail">
                <span>Route1:</span> <span><%= rs1.getString("route1") %></span>
            </div>
            
            
         <form action="status3" method="post" class="p-3">
    <input type="hidden" name="BID" value="<%= rs1.getInt("BID") %>">

    <!-- Select Status -->
    <div class="booking-detail">
        <span>Status:</span>
        <div class="d-flex justify-content-start">
            <div class="custom-control custom-radio mr-4">
                <input type="radio" name="status1" id="yes" value="YES" class="custom-control-input">
                <label class="custom-control-label" for="yes">
                    <span class="status-label">Yes</span>
                </label>
            </div>
            <div class="custom-control custom-radio">
                <input type="radio" name="status1" id="no" value="NO" class="custom-control-input">
                <label class="custom-control-label" for="no">
                    <span class="status-label">No</span>
                </label>
            </div>
        </div>
    </div>

    <!-- Submit Button -->
    <div class="form-submit">
        <input type="submit" name="ADD" value="Submit">
    </div>
</form>

        </div>
        <%
                        }
                    } else {
                        session.setAttribute("msg", "Session Out Please Login");
                        response.sendRedirect("USER.jsp");
                    }
                } catch (Exception e) {
                    out.println(e);
                }
            } else {
                session.setAttribute("msg", "Session Out Please Login");
                response.sendRedirect("CLIENT_LOGIN.jsp");
            }
        %>
    </div>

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
        
        
        