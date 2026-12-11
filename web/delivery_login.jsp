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
    color: white; /* Change the text color to white */
    font-weight: bold;
    border-radius: 5px;
}
 .navbar-dark .navbar-nav .nav-link{
    color:#fff;
}
           /* Custom Styles */
        .active {
            background-color: #f0c14b !important;
            color: #333 !important;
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
                  <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <!-- User Dropdown -->
                <li class="nav-item dropdown ">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Donor
                    </a>
                    <div class="dropdown-menu" aria-labelledby="userDropdown">
                        <a class="dropdown-item " href="User.jsp">Register</a>
                        <a class="dropdown-item" href="User_login.jsp">Login</a>
                    </div>
                </li>
                
                <!-- Hotel Dropdown -->
                <li class="nav-item dropdown ">
                    <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Hotel
                    </a>
                    <div class="dropdown-menu" aria-labelledby="hotelDropdown">
                        <a class="dropdown-item" href="hotel_reg.jsp">Register</a>
                        <a class="dropdown-item " href="hotel_log.jsp">Login</a>
                    </div>
                </li>
                
                <!-- Orphanage Dropdown -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="orphanageDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Orphanage
                    </a>
                    <div class="dropdown-menu" aria-labelledby="orphanageDropdown">
                        <a class="dropdown-item" href="orphanage_reg.jsp">Register</a>
                        <a class="dropdown-item" href="orphanage_login.jsp">Login</a>
                    </div>
                </li>
                <li class="nav-item"><a class="nav-link" href="add_deliveryperson.jsp">Volunteer Register</a></li>
                <li class="nav-item active"><a class="nav-link" href="delivery_login.jsp">Volunteer Login</a></li>
                <!-- Admin -->
                <li class="nav-item">
                    <a class="nav-link" href="Admin.jsp">Admin</a>
                </li>

                <!-- Delivery Person -->
                
            </ul>
        </div>
    </div>
</nav>
    <div class="container">
        <div class="hero-section">
            <h1>CONNECT & CARE</h1>
            <p>Join us in reducing food wastage and promoting sustainable practices.</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>
 <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>

  <!--/ Carousel Star /-->
  <div class="container registration-form">
        
                      <form class="card-header-d" action="delivery_login" method="post">
                          
                            <center>  <h2><font face="Georgia" color="#0C6E69">DELIVERY LOGIN PAGE</font></h2> <br>
                                  <br><table border="5">
                                          
                    <tr><td> <font face="Georgia" color="Black"> DELIVERY MAILID :</td><td><input type="text" value="" id="hname" name="mail"></td></tr>
                    <tr></tr><tr></tr>
                    <tr><td><font face="Georgia" color="Black">PASSWORD :</td><td><input type="password" value="" id="Pass" name="Pass"></td></tr>
                
                    </table>
                                      <br><br>
                                      <input type="submit" value="LOGIN"></center>
                    </form>
                </div>
              </div>
              </div>
  <br>


    <!-- Footer -->
    <div class="footer">
        <p>2025 Food Waste Management. All Rights Reserved.</p>
    </div>

    <!-- JavaScript and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
