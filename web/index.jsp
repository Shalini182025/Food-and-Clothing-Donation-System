<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Wastage Management</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        body {
            font-family: 'Arial', sans-serif;
        }

        /* Navbar */
        .navbar {
            background-color: #2c3e50;
        }
        .navbar-brand img {
            height: 50px;
        }
        .navbar-dark .navbar-nav .nav-link {
            color: white;
            transition: color 0.3s;
            padding: 10px 15px;
            border-radius: 5px;
        }
        .navbar-dark .navbar-nav .nav-link:hover,
        .navbar-dark .navbar-nav .nav-link.active {
            background-color: #f39c12;
            color: white;
        }

        /* Hero Section */
        .hero-section {
            height: 100vh;
            background: url('IMAGES/hotel6.jpg') no-repeat center center/cover;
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
        .cta-button {
            background: #f39c12;
            color: white;
            padding: 12px 30px;
            border-radius: 5px;
            font-size: 1.2rem;
            transition: 0.3s;
        }
        .cta-button:hover {
            background: #e67e22;
        }

        /* Blog Section */
        .blog-section {
            padding: 50px 0;
            background: #f5f5f5;
            text-align: center;
        }
        .blog-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .blog-card:hover {
            transform: translateY(-5px);
        }

        /* Contact Section */
        .contact-section {
            padding: 50px 20px;
            background-color: #2c3e50;
            color: white;
            text-align: center;
        }
        .contact-form input, .contact-form textarea {
            width: 100%;
            padding: 10px;
            border-radius: 5px;
            border: none;
            margin-bottom: 10px;
        }
        .contact-form button {
            background: #f39c12;
            color: white;
            padding: 12px 30px;
            border-radius: 5px;
            font-size: 1.2rem;
        }

        /* Footer */
        .footer {
            background: #222;
            color: white;
            text-align: center;
            padding: 20px 0;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
 
    
     <nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="#">
            <img src="IMAGES/LOGO.jpg" alt="Logo"> Food Waste Mgmt
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item me-3"><a class="nav-link" href="index.jsp">Home</a></li>
                
                <!-- User Dropdown -->
                <li class="nav-item dropdown me-3">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">Donor</a>
                    <ul class="dropdown-menu">
                       <a class="dropdown-item " href="User.jsp">Register</a>
                        <a class="dropdown-item" href="User_login.jsp">Login</a>
                       
                    </ul>
                </li>

                <!-- Hotel Dropdown -->
                <li class="nav-item dropdown me-3">
                    <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-bs-toggle="dropdown">Hotel</a>
                    <ul class="dropdown-menu">
                         <a class="dropdown-item" href="hotel_reg.jsp">Register</a>
                        <a class="dropdown-item" href="hotel_log.jsp">Login</a>
                    </ul>
                </li>

                <!-- Orphanage Dropdown -->
                <li class="nav-item dropdown me-3">
                    <a class="nav-link dropdown-toggle" href="#" id="orphanageDropdown" role="button" data-bs-toggle="dropdown">Orphanage</a>
                    <ul class="dropdown-menu">
                        <a class="dropdown-item" href="orphanage_reg.jsp">Register</a>
                        <a class="dropdown-item" href="orphanage_login.jsp">Login</a>
                    </ul>
                </li>
                 <li class="nav-item"><a class="nav-link" href="add_deliveryperson.jsp">Volunteer Register</a></li>
                <li class="nav-item me-3"><a class="nav-link" href="delivery_login.jsp">Volunteer Login</a></li>
  <li class="nav-item"><a class="nav-link" href="Admin.jsp">Admin</a></li>
 
              
            </ul>
        </div>
    </div>
</nav>

    <!-- Hero Section -->
    <div class="hero-section">
        <h1>CONNECT & CARE</h1>
        <p>Join us in reducing food wastage and promoting sustainability.</p>
        <button class="cta-button" onclick="displayAlert()">Get Started</button>
    </div>

    <!-- Blog Section -->
    <div class="container blog-section">
        <h2>Latest Blogs</h2>
        <div class="row">
            <div class="col-md-4">
                <div class="blog-card">
                    <h3>Reduce Food Waste</h3>
                    <p>Learn ways to minimize food wastage at home and in businesses.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="blog-card">
                    <h3>Donating Surplus Food</h3>
                    <p>How restaurants and individuals can donate food safely.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="blog-card">
                    <h3>Sustainable Practices</h3>
                    <p>Eco-friendly ways to manage food and reduce waste.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Contact Section -->
    <div class="contact-section">
        <h3>Contact Us</h3>
        <form class="contact-form">
            <input type="text" placeholder="Your Name">
            <input type="email" placeholder="Your Email">
            <textarea placeholder="Your Message"></textarea>
            <button type="submit">Send Message</button>
        </form>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <p>&copy; 2025 Food Wastage Management | <a href="#">Privacy Policy</a></p>
    </footer>

    <script>
        function displayAlert() {
            alert("Welcome to the Food Wastage Management System!");
        }

        // Set active class dynamically
        document.addEventListener("DOMContentLoaded", function () {
            const currentLocation = window.location.pathname.split("/").pop();
            document.querySelectorAll(".nav-link").forEach(link => {
                if (link.getAttribute("href") === currentLocation) {
                    link.classList.add("active");
                }
            });
        });
    </script>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
