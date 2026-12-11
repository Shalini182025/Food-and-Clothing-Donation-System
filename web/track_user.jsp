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
  

  

    .row-container {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 20px;
    }

    .card {
      border: none;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
      margin-bottom: 20px;
      overflow: hidden;
      background-color: #fff;
      width: 100%;
      max-width: 350px;
      transition: transform 0.3s ease-in-out;
    }
    .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
}

    .card:hover {
      transform: scale(1.05);
    }

    .card-header {
      background-color: #007bff;
      color: #fff;
      padding: 15px;
      font-size: 18px;
      font-weight: bold;
    }

    .card-body {
      padding: 20px;
    }

    .data-row {
      display: flex;
      justify-content: space-between;
      margin-bottom: 12px;
    }

    .data-row span {
      font-weight: 500;
      color: #555;
    }

    .data-label {
      font-weight: bold;
      color: #007bff;
    }

    @media (max-width: 768px) {
      .card {
        max-width: 100%;
      }
    }
  </style>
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
                    <li class="nav-item"><a class="nav-link" href="user_home.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="food_uploaded.jsp">Food Upload</a></li>
                    <li class="nav-item"><a class="nav-link active" href="track_admin.jsp">Track food</a></li>
                    <li class="nav-item"><a class="nav-link" href="view_userreview.jsp">View Review</a></li>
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

  <div class="container">
        <section class="stats-count py-lg-4 py-md-3 py-sm-3 py-3">
            <div class="text-center">
      <%
        Integer id = (Integer) session.getAttribute("U_Id");
        String name = (String) session.getAttribute("User");
        if (id != null && name != null) {
            try {
                DbConnection db = new DbConnection();
                ResultSet ts = db.Select("SELECT * FROM register WHERE s_no='" + id + "'");
                if (ts.next()) {
                    String username = ts.getString("Mailid");
                    DbConnection db1 = new DbConnection();
                    %>
                    
                    
                    
                    <%
                           String ID=request.getParameter("ID");
                    String query = "select * from allocate_deliveryuser WHERE ID='" + ID + "'";
                    ResultSet rs1 = db1.Select(query);
                    while (rs1.next()) {
      %>
      <center>
      <div class="card">
        <div class="card-header">
          <%= rs1.getString("f_name") %> - Delivery Information
        </div> 
        <div class="card-body">
          <div class="data-row">
            <span class="data-label">ID:</span> <span><%= rs1.getInt("ID") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">User Name:</span> <span><%= rs1.getString("f_name") %></span>
          </div>
       
          <div class="data-row">
            <span class="data-label">User Number:</span> <span><%= rs1.getString("number") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Food Type:</span> <span><%= rs1.getString("FTYPE") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Food Item:</span> <span><%= rs1.getString("fitem") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Orphanage Name:</span> <span><%= rs1.getString("fname") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Orphanage Number:</span> <span><%= rs1.getString("num") %></span>
          </div>
         
          <div class="data-row">
            <span class="data-label">Orphanage Address:</span> <span><%= rs1.getString("add") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Delivery Person:</span> <span><%= rs1.getString("dname") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Route 1:</span> <span><%= rs1.getString("route1") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Status 1:</span> <span><%= rs1.getString("status1") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Route 2:</span> <span><%= rs1.getString("route2") %></span>
          </div>
          <div class="data-row">
            <span class="data-label">Status 2:</span> <span><%= rs1.getString("status2") %></span>
          </div></center>
        </div>
      </div>
      <% 
                    }
                }
            } catch (Exception e) {
                out.println(e);
            }
        } else {
            session.setAttribute("msg", "Session Out Please Login");
            response.sendRedirect("error.jsp");
        }
      %>
    </div>
  </div>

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

