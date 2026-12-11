<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Food Waste Management</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style> 
 /* General Styles */
body {
    background-color: #f9f9f9;
    color: #333;
    font-family: 'Arial', sans-serif;
    margin: 0;
    padding: 0;
}

/* Navbar Styles */
.navbar {
    background: rgba(0, 0, 0, 0.6); /* Semi-transparent background */
    padding: 15px 30px;
    transition: all 0.3s ease-in-out;
}
.navbar-brand img {
    height: 50px;
}
.navbar-nav .nav-item {
    margin: 0 20px; /* Increased spacing */
}
.navbar-nav .nav-link {
    font-size: 18px;
    color: #fff;
    transition: 0.3s;
}
.navbar-nav .nav-item .nav-link:hover {
    color: #f0c14b;
}
.navbar-nav .nav-item .nav-link.active {
    background-color: #f0c14b;
    color: white;
    font-weight: bold;
    border-radius: 5px;
    padding: 10px 15px;
}

/* Full-Width Hero Carousel */
.hero-carousel {
    width: 100vw;
    height: 100vh;
    position: relative;
}
.hero-carousel .carousel-item img {
    width: 100vw;
    height: 100vh;
    object-fit: cover;
}

/* Carousel Controls */
.carousel-control-prev, .carousel-control-next {
    filter: invert(100%); /* Makes controls visible on dark images */
    width: 5%;
}
.carousel-control-prev-icon,
.carousel-control-next-icon {
    background-size: 60px;
}

/* Overlay Text (Optional) */
.carousel-caption {
    position: absolute;
    bottom: 20%;
    left: 50%;
    transform: translateX(-50%);
    text-align: center;
    background: rgba(0, 0, 0, 0.6);
    padding: 20px;
    border-radius: 10px;
    color: #fff;
    max-width: 600px;
    font-size: 1.5em;
}
    .navbar-dark .navbar-nav .nav-link{
    color:#fff;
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
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Admin Dashboard
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link active" href="admin_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="approvalDropdown" role="button" data-toggle="dropdown">Approval</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="USER_req.jsp">Donor Approval</a>
                                <a class="dropdown-item" href="hotel_req.jsp">Hotel Approval</a>
                            <a class="dropdown-item" href="ORPHANAGE_req.jsp">Orphanage Approvals</a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="requestDropdown" role="button" data-toggle="dropdown">Orphan Requests</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_req.jsp">Orphan Req Donor Food</a>
                            <a class="dropdown-item" href="View_Clothes_Req.jsp">Orphan Req Clothes</a>
                            <a class="dropdown-item" href="viewhotel_req.jsp">Orphan Req Hotel Food</a>
                            
                        </div>
                    </li>
                    
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section with Carousel -->
<!-- Hero Section with Full-Width Carousel -->
<div id="heroCarousel" class="carousel slide hero-carousel" data-ride="carousel">
    <div class="carousel-inner">
        <div class="carousel-item active">
            <img src="IMAGES/adminhome1.jpg" alt="Reducing Food Waste">
            <div class="carousel-caption">
                <h2>Reducing Food Waste</h2>
                <p>Connecting surplus food with those in need.</p>
            </div>
        </div>
        <div class="carousel-item">
            <img src="IMAGES/admin2.jpg" alt="Helping Orphanages">
            <div class="carousel-caption">
                <h2>Helping Orphanages</h2>
                <p>Providing meals to underprivileged children.</p>
            </div>
        </div>
        <div class="carousel-item">
            <img src="IMAGES/slide3.jpg" alt="Connecting Resources">
            <div class="carousel-caption">
                <h2>Connecting Resources</h2>
                <p>Bridging the gap between donors and recipients.</p>
            </div>
        </div>
    </div>
    <!-- Previous & Next Controls -->
    <a class="carousel-control-prev" href="#heroCarousel" role="button" data-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    </a>
    <a class="carousel-control-next" href="#heroCarousel" role="button" data-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
    </a>
</div>


    <!-- Dashboard Section -->
    <div class="container dashboard-section">
        <div class="row">
            <div class="col-md-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-check-circle fa-3x mb-3 text-success"></i>
                        <h5>Approve Requests</h5>
                        <p>Manage user, hotel, and orphanage approval requests.</p>
                        <a href="USER_req.jsp" class="btn btn-success">Go to Approvals</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-hand-holding-heart fa-3x mb-3 text-warning"></i>
                        <h5>View Donations</h5>
                        <p>Track and manage donations from hotels and users.</p>
                        <a href="view_available_food.jsp" class="btn btn-warning">View Donations</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <i class="fas fa-user-plus fa-3x mb-3 text-primary"></i>
                        <h5>Add Delivery Personnel</h5>
                        <p>Ensure efficient logistics by adding delivery personnel.</p>
                        <a href="add_deliveryperson.jsp" class="btn btn-primary">Add Personnel</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

  
    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
