<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Waste Management - Delivery Person</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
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
        .delivery-process {
            padding: 50px 20px;
            background-color: #ffffff;
            margin-top: 50px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .delivery-process h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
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

                
                    <li class="nav-item active"><a class="nav-link active" href="delivery_home.jsp">Home</a></li>
                       <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Assigned Deliveries</a>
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
 <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
    <!-- Hero Section -->
    <div class="container">
        <div class="hero-section">
            <h1>CONNECT & CARE</h1>
            <p>Efficiently Delivering Food to Reduce Hunger</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>

    <!-- Delivery Process Section -->
    <div class="container delivery-process">
        <h2>How We Support Delivery Personnel</h2>
        <p>Our platform ensures smooth and easy food deliveries, connecting you with users and hotels.</p>
        <div class="row">
            <div class="col-md-6 d-flex justify-content-center">
                <img src="IMAGES/delivery1.jpg" alt="Food Delivery">
            </div>
            <div class="col-md-6 d-flex justify-content-center">
                <img src="IMAGES/delivery2.jpg" alt="Delivery Process">
            </div>
        </div>
    </div>

    <!-- Dashboard Section -->
    <div class="container dashboard-section">
        <div class="row">
            <div class="col-md-6">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-box-open fa-3x mb-3" style="color: #4CAF50;"></i>
                        <h5>View Assigned Deliveries</h5>
                        <p>Check the deliveries assigned to you and start your route.</p>
                        <a href="assigned_food_deliveries.jsp" class="btn btn-success">View Deliveries</a>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-check-circle fa-3x mb-3" style="color: #4CAF50;"></i>
                        <h5>Complete Delivery</h5>
                        <p>Update the status once the food is successfully delivered.</p>
                        <a href="completed_deliveries.jsp" class="btn btn-success">Mark as Delivered</a>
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
                alert("Welcome to Food Wastage Management for Delivery Personnel!");
            }
        </script>
</body>
</html>
