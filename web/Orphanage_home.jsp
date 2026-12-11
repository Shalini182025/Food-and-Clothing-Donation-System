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
            height: 100vh;
            background: url('IMAGES/o2.jpg') no-repeat center center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            text-align: center;
            color: white;
            padding: 20px;
        }
          .hero-section h1 {
            font-size: 3rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }

 

        /* Button Styling */
        .cta-button {
            background-color: #ff6600;
            color: white;
            padding: 10px 20px;
            border: none;
            cursor: pointer;
            font-size: 18px;
            border-radius: 5px;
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
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
        <div class="container">
            <a class="navbar-brand" href="#">
               
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link active" href="Orphanage_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Items</a>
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
   
        <div class="hero-section">
            <h1>CONNECT & CARE</h1>
            <p>Connecting Orphanages to Food Resources to Reduce Hunger</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>

    <!-- Donation Process Section -->
    <div class="container donation-process">
        <h2>How We Help Orphanages</h2>
      <div class="row">
    <div class="col-md-6 d-flex justify-content-center">
        <img src="IMAGES/orphan1.jpg" alt="Supporting Orphanages">
    </div>
    <div class="col-md-6 d-flex justify-content-center">
        <img src="IMAGES/orphan3.jpg" alt="Orphanage Support">
    </div>
</div>
    </div>

    <!-- Dashboard Section -->
    <div class="container dashboard-section">
        <div class="row">
            <div class="col-md-6">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-utensils fa-3x mb-3" style="color: #4CAF50;"></i>
                        <h5>View Available Food</h5>
                        <p>Explore food donations from users and hotels in your area.</p>
                        <a href="view_available_food.jsp" class="btn btn-success">View Food</a>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-hand-holding-heart fa-3x mb-3" style="color: #4CAF50;"></i>
                        <h5>Request Food</h5>
                        <p>Submit a request for food donations to support your orphanage.</p>
                        <a href="request_food.jsp" class="btn btn-success">Request Food</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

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
