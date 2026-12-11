<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Waste Management - Orphanage</title>
    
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
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
            font-size: 1.1em;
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
       <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
    <style>
    /* Container Styling */
    .container1 {
        max-width: 600px;
        margin: 50px auto;
        background-color: #ffffff;
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        transition: all 0.4s ease-out;
        overflow: hidden;
    }

    .container1:hover {
        transform: translateY(-10px);
        box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
    }

    /* Header Styling */
    h1 {
        text-align: center;
        font-size: 2.8em;
        color: #ff6b81;
        font-family: 'Poppins', sans-serif;
        margin-bottom: 30px;
        font-weight: 700;
        letter-spacing: 3px;
        text-transform: uppercase;
        animation: fadeIn 1s ease-out;
    }

    /* Input Fields Styling */
    input[type="text"],
    input[type="email"],
    input[type="number"],
    textarea {
        width: 100%;
        padding: 18px;
        margin-bottom: 20px;
        border: 2px solid #ddd;
        border-radius: 12px;
        font-size: 1.1em;
        background-color: #f7f7f7;
        color: #333;
        box-sizing: border-box;
        transition: border-color 0.3s ease, box-shadow 0.3s ease;
    }

    input[type="text"]:focus,
    input[type="email"]:focus,
    input[type="number"]:focus,
    textarea:focus {
        border-color: #ff6b81;
        box-shadow: 0 0 10px rgba(255, 107, 129, 0.4);
        outline: none;
    }

    /* Textarea Styling */
    textarea {
        resize: vertical;
        min-height: 120px;
    }

    /* Submit Button Styling */
    input[type="submit"] {
        background: linear-gradient(45deg, #ff6b81, #ffab5d);
        color: #fff;
        padding: 16px 32px;
        font-size: 1.2em;
        border: none;
        border-radius: 50px;
        cursor: pointer;
        transition: all 0.3s ease-out;
        width: 100%;
        font-weight: 600;
        text-transform: uppercase;
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
    }

    input[type="submit"]:hover {
        background: linear-gradient(45deg, #ffab5d, #ff6b81);
        transform: translateY(-5px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
    }

    input[type="submit"]:active {
        background: linear-gradient(45deg, #ff6b81, #ffab5d);
        transform: translateY(0);
    }

    /* Message Styling */
    .message {
        margin-top: 20px;
        color: #333;
        font-size: 1.2em;
        text-align: center;
        font-family: 'Poppins', sans-serif;
        font-weight: 500;
    }

    /* Animation for Header */
    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(-30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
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
                    <li class="nav-item "><a class="nav-link" href="Orphanage_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Items</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_extrafood.jsp">Donor Food Details</a>
                             <a class="dropdown-item" href="view_extrafood.jsp">Hotel Food Details</a>
                             <a class="dropdown-item" href="view_clothes.jsp">Donor Cloth Details</a>
                        </div>
                    </li>
                     <li class="nav-item dropdown">
                        <a class="nav-link active dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Add Review</a>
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
            <p>Connecting Orphanages to Food Resources to Reduce Hunger</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>

    
    <div class="container1">
        <h1>User Review</h1>
          <%
        Integer id = (Integer) session.getAttribute("U_Id");
        String name = (String) session.getAttribute("User");

        if (id != null && name != null) {
            DbConnection db = new DbConnection();
            ResultSet rs = db.Select("SELECT * FROM orphanage_reg  WHERE s_no ='" + id + "' AND fname='" + name + "'");
                        if (rs.next()) {
                           
            %>
              <%

             String id1=request.getParameter("ID");
             String mail_id=request.getParameter("mail_id");
    %>
        <form action="user_review" method="post">
            <table>
            <label for="sentence"></label>
            <textarea id="sentence" name="sentence" rows="5" required></textarea>
  <tr>
   <input class="form-control" type="hidden" value="<%=id1%>" name="id" readonly="">
    <input class="form-control" type="hidden" value="<%=mail_id%>" name="mail_id" readonly="">
   </td>
                                                        </tr></table>
           

            <input type="submit" value="Submit Review">
        </form>

        <div class="message">
            <!-- This div can be used to display messages or results from the server -->
        </div>
    </div>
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
    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script>
        function displayAlert() {
            alert("Welcome to Food Wastage Management for Orphanages!");
        }
    </script>
</body>
</html>
