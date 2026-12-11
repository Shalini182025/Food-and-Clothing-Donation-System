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
        .navbar-nav .nav-item .nav-link.active {
            background-color: #f0c14b;
            color: #333;
            font-weight: bold;
            border-radius: 5px;
        }
        .navbar-dark .navbar-nav .nav-link{
    color:#fff;
}

.navbar-nav .nav-item {
    margin: 0 10px; /* Adds space between nav items */
}

.navbar-nav .nav-link {
    padding: 10px 15px; /* Increases padding inside the links */
    font-size: 16px; /* Adjusts font size for better readability */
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
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
        /* Centering and styling the form container */
.registration-form {
    width: 100%;
    max-width: 500px;
    margin: 50px auto;
    padding: 20px;
    background: rgba(255, 255, 255, 0.9);
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    text-align: left;
    font-family: 'Arial', sans-serif;
}

/* Form heading */
h2 {
    text-align: center;
    color: #0C6E69;
    margin-bottom: 20px;
    font-weight: bold;
}

/* Label styling */
label {
    font-weight: bold;
    color: #333;
}

/* Input fields */
input[type="text"],
input[type="email"],
input[type="password"],
input[type="date"],
input[type="tel"],
input[type="file"] {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 16px;
    outline: none;
    transition: 0.3s ease-in-out;
}

/* Input focus effect */
input:focus {
    border-color: #0C6E69;
    box-shadow: 0 0 8px rgba(12, 110, 105, 0.5);
}

/* Radio buttons */
.form-check {
    display: inline-block;
    margin-right: 10px;
}

/* File input styling */
.form-control-file {
    border: none;
}

/* Submit Button */
.btn-success {
    width: 100%;
    padding: 10px;
    font-size: 18px;
    border: none;
    border-radius: 5px;
    background: #0C6E69;
    color: #fff;
    cursor: pointer;
    transition: 0.3s;
 }

/* Button hover effect */
.btn-success:hover {
    background: #094a47;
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
                <li class="nav-item dropdown active">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Donor
                    </a>
                    <div class="dropdown-menu" aria-labelledby="userDropdown">
                        <a class="dropdown-item active" href="User.jsp">Register</a>
                        <a class="dropdown-item" href="User_login.jsp">Login</a>
                    </div>
                </li>
                
                <!-- Hotel Dropdown -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Hotel
                    </a>
                    <div class="dropdown-menu" aria-labelledby="hotelDropdown">
                        <a class="dropdown-item" href="hotel_reg.jsp">Register</a>
                        <a class="dropdown-item" href="hotel_log.jsp">Login</a>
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
                <li class="nav-item me-3"><a class="nav-link" href="delivery_login.jsp">Volunteer Login</a></li>
                <!-- Admin -->
                <li class="nav-item">
                    <a class="nav-link" href="Admin.jsp">Admin</a>
                </li>

                <!-- Delivery Person -->
               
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

    <!-- User Registration Form -->
    <div class="container registration-form">
    <h2 class="text-center">Donor Registration</h2>

    <form action="reg" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">

        <div class="form-group">
            <label for="fname">Donor Name:</label>
            <input type="text" class="form-control" name="fname" id="fname" required>
        </div>

        <div class="form-group">
            <label>Gender:</label><br>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="Gen" id="male" value="male" checked>
                <label class="form-check-label" for="male">Male</label>
            </div>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="Gen" id="female" value="female">
                <label class="form-check-label" for="female">Female</label>
            </div>
        </div>

        <div class="form-group">
            <label for="mailid">Mail ID:</label>
            <input type="email" class="form-control" name="Mailid" id="mailid" required>
        </div>

        <div class="form-group">
            <label for="pass">Password:</label>
            <input type="password" class="form-control" name="Pass" id="pass" required>
        </div>

        <div class="form-group">
            <label for="inputDate">DOB:</label>
            <input type="date" class="form-control" name="inputDate" id="inputDate" required>
        </div>

        <div class="form-group">
            <label for="num">Mobile No:</label>
            <input type="tel" class="form-control" name="num" id="num" required>
        </div>

        <div class="form-group">
            <label for="add">Address:</label>
            <input type="text" class="form-control" name="add" id="add" required>
        </div>

        <div class="form-group">
    <label for="docType">Select Document Type:</label>
    <select class="form-control" id="docType" name="doc_list" required>
        <option value="">-- Select Document --</option>
        <option value="Aadhar">Aadhar Card</option>
        <option value="Passport">Passport</option>
        <option value="PAN">PAN Card</option>
        <option value="Voter ID">Voter ID</option>
        <option value="Driving License">Driving License</option>
    </select>
</div>
       
        <div class="form-group">
            <label for="docImage">Upload Document Image:</label>
            <input type="file" class="form-control-file" name="doc_img" id="docImage" accept="image/*" required>
        </div>

        <div class="form-group">
            <label for="img">Profile Picture:</label>
            <input type="file" class="form-control-file" name="img" id="img" accept="image/*">
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-success">Register</button>
        </div>
    </form>
</div>
<script>
function Validate_Data() {

    let fname = document.getElementById("fname").value.trim();
    let email = document.getElementById("mailid").value.trim();
    let pass = document.getElementById("pass").value.trim();
    let dob = document.getElementById("inputDate").value;
    let mobile = document.getElementById("num").value.trim();
    let address = document.getElementById("add").value.trim();
    let img = document.getElementById("img").value;

    // 1. Validate username
    if (fname === "") {
        alert("Please enter User Name");
        return false;
    }

    // 2. Validate email
    let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        alert("Enter a valid Email ID");
        return false;
    }

    // 3. Password validation
    if (pass.length < 4) {
        alert("Password must be at least 4 characters long");
        return false;
    }

    // 4. DOB validation
    let today = new Date().toISOString().split("T")[0];
    if (dob === "" || dob >= today) {
        alert("Please select a valid Date of Birth");
        return false;
    }

    // 5. Mobile number validation (10 digits)
    let mobilePattern = /^[0-9]{10}$/;
    if (!mobilePattern.test(mobile)) {
        alert("Enter a valid 10-digit Mobile Number");
        return false;
    }

    // 6. Address validation
    if (address.length < 5) {
        alert("Address must be at least 5 characters long");
        return false;
    }

    // 7. Image file validation (optional)
    if (img === "") {
            alert("Only JPG, JPEG, PNG, GIF images are allowed");
            return false;
        
    }

    return true;  // allow the form to submit
}
</script>

 <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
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
