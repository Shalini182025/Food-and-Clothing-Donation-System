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
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-md navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Food Waste Mgmt
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item"><a class="nav-link " href="hotel_home.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="hotelfood_upload.jsp">Food Upload</a></li>
                    <li class="nav-item"><a class="nav-link active" href="track_adminhotel.jsp">Track food</a></li>
                    <li class="nav-item"><a class="nav-link" href="view_hotelreview.jsp">View Review</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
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
  
  <!--/ Carousel Star /-->
 <section class="stats-count py-lg-4 py-md-3 py-sm-3 py-3">
            <div class="text-center">
        <center><h3>VIEW TRACK DETAILS</h3></center>
        <br>
         <%
                    Integer id = (Integer) session.getAttribute("U_Id");
                    String name = (String) session.getAttribute("User");
                    if (id != null && name != null) {
                        try {
                            DbConnection db = new DbConnection();
                            ResultSet ts = db.Select("SELECT * FROM hotel_reg WHERE ID='" + id + "'");
                            if (ts.next()) {
                                String username = ts.getString("Mailid");
                %>
      
       <table border="1" align="center">
          <tr>
                    <th>ID</th>
                    <th>HOTEL NAME</th>
                 
                    <th>HOTEL NUMBER</th>
                    <th>HOTEL LOCATION</th>
                   
                    <th>FOOD TYPE</th>
                    <th>FOOD ITEM</th>
                    <th>ORPHANAGE NAME</th>
                    <th>ORPHANAGE NUMBER</th>
                  
                    <th>ORPHANAGE ADDRESS</th>
                    <th>DELIVERY PERSON</th>
                     
                     <th>UPDATE</th>
                </tr>
               <%
                   DbConnection db1=new  DbConnection();
                   String query="select * from allocate_deliveryhotel  WHERE Mail_id='" + username + "'";
                   ResultSet rs1=db1.Select(query);
                   while(rs1.next())
                   {
               %>

       <tr>
                    <td><%= rs1.getInt("BID") %></td>
                    <td><%= rs1.getString("h_name") %></td>
                 
                    <td><%= rs1.getString("number") %></td>
                    <td><%= rs1.getString("loc1") %></td>
                  
                    <td><%= rs1.getString("FTYPE") %></td>
                    <td><%= rs1.getString("fitem") %></td>
                    <td><%= rs1.getString("fname") %></td>
                    <td><%= rs1.getString("num") %></td>
                 
                    <td><%= rs1.getString("add") %></td>
                    <td><%= rs1.getString("dname") %></td>
                     
                  
                     <td><a href="track_hotel.jsp?BID=<%=rs1.getString("BID")%>">TRACK</a>
                                          
                                       </td>
                   
                </tr>
           <%
                   }
           %>
       </table>
         
                <%
                            } else {
                                session.setAttribute("msg", "Session Out Please Login");
                                response.sendRedirect("error.jsp");
                            }
                        } catch (Exception e) {
                            out.println(e);
                        }
                    } else {
                        session.setAttribute("msg", "Session Out Please Login");
                        response.sendRedirect("error.jsp");
                    }
                %>
      <br>
      <br>
      <br>
      <br>
      <br>
    </div>
  </section>
              </div>
            </div>
     <div class="footer">
        <p>&copy; 2024 Food Wastage Management. All Rights Reserved.</p>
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
