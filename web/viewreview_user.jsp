<%@page import="Connection.DbConnection"%>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.ResultSet" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - View Review</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Arial', sans-serif;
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
.navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
        
        /* Review Section */
        .review-section {
            background: #fff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            margin-top: 40px;
        }

        .review-section h3 {
            color: #2c3e50;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .review-card {
            background: #f7f7f7;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }

        .review-card h4 {
            font-size: 1.4em;
            color: #34495e;
            font-weight: bold;
        }
.review-section {
    background: #f4f6f7; /* Soft light color */
    padding: 40px;
    border-radius: 10px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    margin-top: 40px;
}

        .review-card p {
            font-size: 1.1em;
            color: #555;
        }
.review-card {
    background: linear-gradient(145deg, #f0f8ff, #e0e7ff); /* Gradient effect */
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    margin-bottom: 30px;
}

        .review-card .score {
            font-size: 1.2em;
            font-weight: bold;
            color: #f39c12;
        }

        .footer {
            background-color: #34495e;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            bottom: 0;
            width: 100%;
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .review-section {
                padding: 20px;
            }
        }

    </style>
</head>
<body>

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
                    <li class="nav-item"><a class="nav-link" href="user_home.jsp">Home</a></li>
                   
                     <li class="nav-item"><a class="nav-link" href="food_uploaded.jsp">Upload Food</a></li>
                   <li class="nav-item"><a class="nav-link" href="upload_clothes.jsp">Upload Clothes</a></li>
                      
                       
                  
                   
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">Account</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="add_account.jsp">Add Account</a>
                            
                             <a class="dropdown-item" href="view_account.jsp">View Account</a>
                        </div>
                    </li>
                  
                      <li class="nav-item"><a class="nav-link" href="View_orphanage_req.jsp">Requests</a></li>
                    
                    
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Reviews</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="view_userreview.jsp">Food Reviews</a>
                            
                             <a class="dropdown-item" href="view_userreviewcloth.jsp">Cloth Reviews</a>
                        </div>
                    </li>
                  
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <!-- Review Section -->
    <div class="container review-section">
        <%
            Integer id = (Integer) session.getAttribute("U_Id");
            String name = (String) session.getAttribute("User");
            String ID = request.getParameter("ID");

            try {
                DbConnection db = new DbConnection();
                
                ResultSet rs1 = db.Select("select * from allocate_deliveryuser where ID ='" + ID + "'");
               
                if (rs1.next()) {
                     String Mail_id = rs1.getString("Mail_id");
        %>

            <center><h3>VIEW REVIEW</h3></center>

            <div class="review-card">
                <h4><%= rs1.getString("fname") %> - Review</h4>
             
                <%
                    // Fetch review details from a different table
                    String query = "SELECT * FROM user_review WHERE allocated_id='" + ID + "' ";
                    ResultSet rs2 = db.Select(query);

                    if (rs2.next()) {
                %>
                <p><strong>Review:</strong> <%= rs2.getString("sentence") %></p>
                <p class="score">Score: <%= rs2.getString("totalScore") %></p>
                <%
                    }
                %>
            </div>

        <%
                } else {
                    session.setAttribute("msg", "Session Out Please Login");
                    response.sendRedirect("CLIENT_LOGIN.jsp");
                }
            } catch (Exception e) {
                out.println(e);
            }
        %>

    </div>

    <!-- Footer -->
    <div class="footer">
        <p>&copy; 2024 Food Wastage Management. All Rights Reserved.</p>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.10.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
