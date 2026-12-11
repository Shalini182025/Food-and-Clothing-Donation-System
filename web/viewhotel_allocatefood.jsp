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
        .navbar-nav {
    margin-left: auto;
}

.navbar-nav .nav-item {
    margin-right: 10px; /* Adjust the spacing */
}

.navbar-nav .nav-item:last-child {
    margin-right: 0; /* Removes space after the last item */
}


    </style>
    
</head>
<body>

    <!-- Navbar -->
   <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Food Waste Mgmt
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav d-flex align-items-center">

                
                    <li class="nav-item active"><a class="nav-link" href="delivery_home.jsp">Home</a></li>
                       <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Assigned Deliveries</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_allocatefood.jsp">Allocated User Food</a>
                            <a class="dropdown-item" href="viewuser_allocatecloth.jsp">Allocated Clothes</a>
                            <a class="dropdown-item" href="viewhotel_allocatefood.jsp">Allocated Hotel Food</a>
                        </div>
                        <li class="nav-item"><a class="nav-link" href="delivery_reply.jsp">Orphan Queries</a></li>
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
            DbConnection db = new DbConnection();
            ResultSet rs = db.Select("SELECT * FROM add_deliveryperson WHERE ID='" + id + "' AND mail='" + name + "'");
                        if (rs.next()) {
            %>
            
                    <!-- Header End -->
        <% String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <% }
        session.removeAttribute("msg");%>


            
            <%

                ResultSet rs1 = db.Select("SELECT * FROM allocate_deliveryhotel WHERE mail='" + name + "' and cmp='NO'");
    %>

   
        <center><h3 style="font-weight:bold;color:#0164F9;"></h3></center>
        <br>
        <center><h1>VIEW HOTEL ALLOCATED FOOD DETAILS</h1></center>
        <table class="table table-bordered" align="center">
            <thead>
                <tr>
                   
                    <th>HOTEL NAME</th>
                   
                    <th>HOTEL NUMBER</th>
                    <th>HOTEL LOCATION</th>
                   
                    <th>FOOD TYPE</th>
                    <th>FOOD ITEM</th>
                    <th>ORPHANAGE NAME</th>
                    <th>ORPHANAGE NUMBER</th>
                 
                    <th>ORPHANAGE ADDRESS</th>
                    <th>DELIVERY PERSON</th>
                     <th>DIRECTIONS</th>
                     
                </tr>
            </thead>
  
     <tbody>
                <%
                    while (rs1.next()) {
                %>
                <tr>
                
                    <td><%= rs1.getString("h_name") %></td>
                    <td><%= rs1.getString("number") %></td>
                    <td><%= rs1.getString("loc1") %></td>
                  
                    <td><%= rs1.getString("FTYPE") %></td>
                    <td><%= rs1.getString("fitem") %></td>
                    <td><%= rs1.getString("fname") %></td>
                    <td><%= rs1.getString("num") %></td>
                   
                    <td><%= rs1.getString("add") %></td>
                    <td><%= rs1.getString("dname") %></td>
                    <%
    String sid = rs1.getString("UID");   // Get SID from rs1 instead of request

    ResultSet rs2 = db.Select("SELECT * FROM hotel_reqorphnage WHERE UID='" + sid + "'");

    String delivery_status = "NO";  // default value

    if (rs2.next()) {
        delivery_status = rs2.getString("delivery_status");
    }
%>



<% if ("NO".equals(delivery_status)) { %>
    
       <td><a href="get_directions1.jsp?s_no=<%=rs1.getInt("BID")%>">GET DIRECTIONS</a></td>
   
<% } else { %>
    <td>Delivered</td>
<% } %>
                     
          
        </tr>
        <%
            }
        %>
    </tbody>
</table>

                             
    <%
            } else {
                session.setAttribute("msg", "Session Out Please Login");
                response.sendRedirect("usrhome.jsp");
            }
        } else {
            session.setAttribute("msg", "Session Out Please Login");
            response.sendRedirect("usrhome.jsp");
        }
    %>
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
