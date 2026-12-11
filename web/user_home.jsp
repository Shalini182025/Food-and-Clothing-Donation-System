<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Waste Management - User Registration</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- Meta Tags for SEO & Social Sharing -->
    <meta name="description" content="Join us in reducing food waste and providing nourishment to those in need.">
    <meta name="keywords" content="food waste, donation, sustainability, hunger relief">
    <meta name="author" content="Your Organization Name">
    <meta property="og:title" content="Food Waste Management">
    <meta property="og:description" content="Join us in reducing food waste and supporting those in need.">
    <meta property="og:image" content="IMAGES/d3.jpg">
    <meta property="og:url" content="yourwebsite.com">
    <meta name="twitter:card" content="summary_large_image">

    <style>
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
            background-color: #f0c14b; /* Highlight active link */
            color: #ffffff;
            font-weight: bold;
            border-radius: 5px;
        }
        .navbar-dark .navbar-nav .nav-link {
            color: #fff;
        }
        .navbar-nav .nav-item .nav-link {
            font-size: 1.2em;
        }

    
            .hero-section {
            height: 100vh;
            background: url('IMAGES/d3.jpg') no-repeat center center/cover;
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


        /* CTA Button */
        .cta-button {
            background-color: #ff6600;
            color: white;
            padding: 10px 20px;
            border: none;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
        }

        /* Registration Form */
        .registration-form {
            margin: 50px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .registration-form h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
        }

        /* Donation Process Section */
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
        .donation-process img {
            max-width: 100%;
            border-radius: 8px;
            margin-bottom: 20px;
            transition: transform 0.3s ease-in-out;
        }
        .donation-process img:hover {
            transform: scale(1.05);
        }

        /* FAQ Section */
        .faq-section {
            padding: 50px 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            margin-top: 50px;
        }
        .faq-section h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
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
                
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item"><a class="nav-link active" href="user_home.jsp">Home</a></li>
                   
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
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Reviews</a>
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

    <!-- Hero Section -->
    <div class="hero-section">
        <h1>CONNECT & CARE</h1>
        <p>Join us in reducing food wastage and promoting sustainable practices.</p>
        <button class="cta-button" onclick="window.location.href='register.jsp'">Get Started</button>
    </div>

    <!-- Donation Process Section -->
    <div class="container donation-process">
        <h2>How Your Donation Helps</h2>
        <div class="row">
            <div class="col-md-6">
                <img src="IMAGES/user1.jpg" alt="Food Donation" loading="lazy">
                <p>Your donation helps reduce hunger and provide nourishment to those who need it the most.</p>
            </div>
            <div class="col-md-6">
                <ul>
                    <li><strong>Reducing Hunger:</strong> Feeding children in orphanages.</li>
                    <li><strong>Improving Health:</strong> Providing essential nutrients.</li>
                    <li><strong>Preventing Food Waste:</strong> Redirecting surplus food.</li>
                </ul>
            </div>
        </div>
    </div>

    <!-- FAQ Section -->
    <div class="container faq-section">
        <h2>Frequently Asked Questions</h2>
        <ul>
            <li><strong>How can I donate food?</strong> Log into your account and upload food details for donation.</li>
            <li><strong>What types of food can I donate?</strong> Non-perishable foods, fresh produce, and safe-to-consume packaged items.</li>
            <li><strong>Can I track the donated food?</strong> Yes, you can track your food donation and distribution.</li>
        </ul>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

</body>
</html>
