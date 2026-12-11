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
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    
    <style> 
 /* General Styles */


/* Form Styles */


.form-group label { font-weight: 600; }
.form-control, .form-control-file { border-radius: 5px; padding: 10px; }
.btn-success { width: 100%; font-size: 1.2em; padding: 12px; border-radius: 5px; }

.autocomplete-suggestions {
    border: 1px solid #ccc; background: #fff; max-height: 150px; overflow-y: auto; position: absolute; z-index: 9999; width: 100%; border-radius: 0 0 5px 5px;
}
.autocomplete-suggestion { padding: 8px; cursor: pointer; }
.autocomplete-suggestion:hover { background-color: #f0c14b; }
.form-group.position-relative { margin-bottom: 25px; }
</style>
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
.navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
}
label{
    font-weight:bold;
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
    font-family: "Georgia", serif;
    color: #0C6E69;
    margin-bottom: 10px;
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
                <li class="nav-item dropdown active">
                    <a class="nav-link dropdown-toggle" href="#" id="orphanageDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Orphanage
                    </a>
                    <div class="dropdown-menu" aria-labelledby="orphanageDropdown">
                        <a class="dropdown-item active" href="orphanage_reg.jsp">Register</a>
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
    <h2 class="text-center">Orphanage Registration</h2>

    <form action="orphanage_register" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data()">

        <div class="form-group">
            <label for="fname">Orphanage Name:</label>
            <input type="text" class="form-control" id="fname" name="fname" required>
        </div>

        <div class="form-group">
            <label for="mail">Mail ID:</label>
            <input type="email" class="form-control" id="mail" name="Mailid" required>
        </div>

        <div class="form-group">
            <label for="pass">Password:</label>
            <input type="password" class="form-control" id="pass" name="Pass" required>
        </div>

        <div class="form-group">
            <label for="mobile">Mobile No:</label>
            <input type="tel" class="form-control" id="mobile" name="num" required>
        </div>

         <div class="form-group position-relative">
                        <label for="add"> Current Address</label>
                        <input type="text" id="add" name="address" class="form-control" placeholder="Enter address" autocomplete="off" required>
                        <div id="autocomplete-list" class="autocomplete-suggestions"></div>
                    </div>

                    <!-- Hidden Latitude & Longitude Fields -->
                    <input type="text" id="lat" name="lat">
                    <input type="text" id="lon" name="long">
                    <div id="map"></div>
                    

        <div class="form-group">
            <label for="aadhar">Aadhar ID:</label>
            <input type="text" class="form-control" id="aadhar" name="aadhar" required>
        </div>

        <div class="form-group">
            <label for="docType">Select Document Type:</label>
            <select class="form-control" id="docType" name="doc_type" required>
                <option value="">-- Select Document --</option>
                <option value="Orphanage Registration Certificate">Orphanage Registration Certificate</option>
                <option value="NGO Registration Certificate">NGO Registration Certificate</option>
                <option value="Trust Deed / Society Deed">Trust Deed / Society Deed</option>
                <option value="12A/80G Certificate">12A / 80G Certificate</option>
                <option value="Orphanage License">Orphanage License</option>
                <option value="FCRA Certificate">FCRA Certificate (if applicable)</option>
                <option value="Aadhar">Aadhar Card (Authorized Person)</option>
                <option value="PAN">PAN Card (Authorized Person)</option>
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
    <!-- Footer -->
    <div class="footer">
        <p>2025 Food Waste Management. All Rights Reserved.</p>
    </div>
    
    
  <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
<script>
var map = L.map('map').setView([20.5937, 78.9629], 5); // Default India
L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19 }).addTo(map);
var marker;

const input = document.getElementById("add");
const suggestionBox = document.getElementById("autocomplete-list");
const latField = document.getElementById("lat");
const lonField = document.getElementById("lon");

input.addEventListener("input", function() {
    const query = input.value;
    if(query.length < 3){ 
        suggestionBox.innerHTML = ""; 
        return; 
    }

    fetch("https://nominatim.openstreetmap.org/search?format=json&addressdetails=1&limit=5&q=" + encodeURIComponent(query))
    .then(response => response.json())
    .then(data => {
        suggestionBox.innerHTML = "";
        data.forEach(item => {
            const div = document.createElement("div");
            div.classList.add("autocomplete-suggestion");
            div.textContent = item.display_name;
            div.dataset.lat = item.lat;
            div.dataset.lon = item.lon;

            div.addEventListener("click", function() {
                input.value = item.display_name;
                suggestionBox.innerHTML = "";

                const lat = item.lat;
                const lon = item.lon;
                latField.value = lat; // Set hidden lat
                lonField.value = lon; // Set hidden lon

                map.setView([lat, lon], 15);

                if(marker){
                    marker.setLatLng([lat, lon]);
                } else {
                    marker = L.marker([lat, lon], {draggable: true}).addTo(map);
                }

                marker.on('dragend', function(e){
                    const pos = marker.getLatLng();
                    latField.value = pos.lat; // Update lat on drag
                    lonField.value = pos.lng; // Update lon on drag
                    fetch("https://nominatim.openstreetmap.org/reverse?format=json&lat=" + pos.lat + "&lon=" + pos.lng)
                    .then(resp => resp.json())
                    .then(res => {
                        if(res.display_name) input.value = res.display_name;
                    });
                });
            });

            suggestionBox.appendChild(div);
        });
    });
});

document.addEventListener("click", function(e){
    if(e.target !== input) suggestionBox.innerHTML = "";
});
 

</script>  
    
    
    
    
    
    
<script>
function Validate_Data() {

    // ORPHANAGE NAME
    let fname = document.getElementById("fname").value.trim();
    if (fname === "") {
        alert("Please enter orphanage name.");
        return false;
    }

    // EMAIL
    let email = document.getElementById("mail").value.trim();
    let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
        alert("Please enter a valid email address.");
        return false;
    }

    // PASSWORD
    let pass = document.getElementById("pass").value.trim();
    if (pass.length < 4) {
        alert("Password must be at least 4 characters.");
        return false;
    }

    // MOBILE NUMBER
    let mobile = document.getElementById("mobile").value.trim();
    let mobileRegex = /^[0-9]{10}$/;
    if (!mobileRegex.test(mobile)) {
        alert("Mobile number must be exactly 10 digits.");
        return false;
    }

    // ADDRESS
    let address = document.getElementById("loc1").value.trim();
    if (address === "") {
        alert("Please enter address.");
        return false;
    }

    // AADHAR
    let aadhar = document.getElementById("aadhar").value.trim();
    let aadharRegex = /^[0-9]{12}$/;
    if (!aadharRegex.test(aadhar)) {
        alert("Aadhar number must be 12 digits.");
        return false;
    }

    // DOCUMENT TYPE
    let docType = document.getElementById("docType").value;
    if (docType === "") {
        alert("Please select a document type.");
        return false;
    }

    // DOCUMENT IMAGE
    let docImage = document.getElementById("docImage").value;
    if (docImage === "") {
        alert("Please upload document image.");
        return false;
    }

    // PROFILE IMAGE
    let profileImg = document.getElementById("img").value;
    if (profileImg === "") {
        alert("Please upload profile picture.");
        return false;
    }

    return true; // allow form submit
}
</script>

    <!-- JavaScript and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    
</body>
</html>