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
    color: white; /* Change the text color to white */
    font-weight: bold;
    border-radius: 5px;
}
 .navbar-dark .navbar-nav .nav-link{
    color:#fff;
}
label{
    font-weight:bold;
}
.navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
        /* Centering the form container */
.registration-form {
    width: 100%;
    max-width: 500px;
    margin: 50px auto;
    padding: 20px;
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(10px);
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    
}

/* Form heading */
h2 {
    text-align:center;
    font-family: "Georgia", serif;
    color: #0C6E69;
    margin-bottom: 20px;
}

/* Styling table */
table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(255, 255, 255, 0.2);
    border-radius: 8px;
    overflow: hidden;
}

/* Table rows and cells */
td {
    padding: 10px;
    color: black;
    font-family: "Georgia", serif;
}

/* Input fields */
input[type="text"],
input[type="password"],
input[type="date"],
input[type="file"] {
    width: 100%;
    padding: 10px;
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
input[type="radio"] {
    margin-right: 5px;
}

/* Submit Button */
input[type="submit"] {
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
input[type="submit"]:hover {
    background: #094a47;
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
    <!-- Navigation -->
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
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Donor
                    </a>
                    <div class="dropdown-menu" aria-labelledby="userDropdown">
                        <a class="dropdown-item" href="User.jsp">Register</a>
                        <a class="dropdown-item" href="User_login.jsp">Login</a>
                    </div>
                </li>
                
                <!-- Hotel Dropdown -->
                <li class="nav-item dropdown active">
                    <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Hotel
                    </a>
                    <div class="dropdown-menu" aria-labelledby="hotelDropdown">
                        <a class="dropdown-item active" href="hotel_reg.jsp">Register</a>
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

    <!-- Registration Form -->
    
        <div class="container registration-form">
            <h2>Hotel Registration</h2>
            <form action="hotel_reg" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">
                <div class="form-group">
                    <label for="hname">Hotel Name:</label>
                    <input type="text" class="form-control" id="hname" name="hname" required>
                </div>
                <div class="form-group">
                    <label for="Mailid">Hotel Email:</label>
                    <input type="email" class="form-control" id="Mailid" name="Mailid" required>
                </div>
                <div class="form-group">
                    <label for="Pass">Password:</label>
                    <input type="password" class="form-control" id="Pass" name="Pass" required>
                </div>
                <div class="form-group">
                    <label for="num">Hotel Phone Number:</label>
                    <input type="tel" class="form-control" id="num" name="num" required>
                </div>
                <div class="form-group">
                    <label for="add">Hotel Address:</label>
                    <textarea class="form-control" id="add" name="add" rows="3" required></textarea>
                </div>
                <div class="form-group">
    <label for="docType">Select Verification Document:</label>
    <select class="form-control" id="docType" name="doc_type" required>
        <option value="">-- Select Document --</option>
        <option value="Business License">Business License</option>
        <option value="GST Certificate">GST Certificate</option>
        <option value="Hotel Registration Certificate">Hotel Registration Certificate</option>
        <option value="PAN">PAN Card</option>
        <option value="FSSAI License">FSSAI License</option>
        <option value="Other">Other</option>
    </select>
</div>

       
        <div class="form-group">
            <label for="docImage">Upload Document Image:</label>
            <input type="file" class="form-control-file" name="doc_img" id="docImage" accept="image/*" required>
        </div>
                <div class="form-group">
                    <label for="img">Hotel Picture:</label>
                    <input type="file" class="form-control-file" id="img" name="img" required>
                </div>
                <div class="text-center">
                    <button type="submit" class="btn btn-success">Register</button>
                </div>
            </form>
        </div>
    
<script>
function Validate_Data() {

    // HOTEL NAME
    let hname = document.getElementById("hname").value.trim();
    if (hname === "") {
        alert("Please enter hotel name.");
        return false;
    }

    // EMAIL
    let email = document.getElementById("Mailid").value.trim();
    let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
        alert("Please enter a valid email address.");
        return false;
    }

    // PASSWORD
    let pass = document.getElementById("Pass").value.trim();
    if (pass.length < 4) {
        alert("Password must be at least 4 characters.");
        return false;
    }

    // PHONE NUMBER
    let phone = document.getElementById("num").value.trim();
    let phoneRegex = /^[0-9]{10}$/;
    if (!phoneRegex.test(phone)) {
        alert("Phone number must be 10 digits.");
        return false;
    }

    // ADDRESS
    let address = document.getElementById("add").value.trim();
    if (address === "") {
        alert("Please enter hotel address.");
        return false;
    }

    // DOCUMENT TYPE
    let docType = document.getElementById("docType").value;
    if (docType === "") {
        alert("Please select a verification document.");
        return false;
    }

    // DOCUMENT IMAGE
    let docImage = document.getElementById("docImage").value;
    if (docImage === "") {
        alert("Please upload document image.");
        return false;
    }

    // HOTEL PICTURE
    let hotelPic = document.getElementById("img").value;
    if (hotelPic === "") {
        alert("Please upload hotel picture.");
        return false;
    }

    return true; // allow form submission
}
</script>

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
