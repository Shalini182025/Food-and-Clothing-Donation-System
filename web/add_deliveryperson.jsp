<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delivery Register - Food Wastage Management</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- Leaflet CSS -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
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

        /* Footer */
        .footer {
            background-color: #2c3e50;
            color: white;
            padding: 10px;
            text-align: center;
            position: fixed;
            bottom: 0;
            width: 100%;
        }

        /* Table Styles */
        table {
            margin-top: 30px;
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        td img {
            max-width: 200px;
            height: auto;
        }

        .btn-approve, .btn-reject {
            padding: 8px 16px;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            background-color: #28a745;
            margin-right: 10px;
        }

        .btn-reject {
            background-color: #dc3545;
        }

        .dropdown-menu a {
            color: #333;
        }

        .dropdown-menu a:hover {
            background-color: #f1f1f1;
        }
    </style>
<style> 
 /* General Styles */


/* Form Styles */
.registration-form {
    margin-top: 30px;
    padding: 30px;
    background: #ffffff;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

#map { height: 300px; width: 100%; margin-bottom: 20px; border-radius: 5px; border: 1px solid #ccc; }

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
</head>
<body>
<%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
%>
<script>alert("<%=msg%>");</script>
<%
    }
    session.removeAttribute("msg");
%>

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
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="orphanageDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Orphanage
                    </a>
                    <div class="dropdown-menu" aria-labelledby="orphanageDropdown">
                        <a class="dropdown-item active" href="orphanage_reg.jsp">Register</a>
                        <a class="dropdown-item" href="orphanage_login.jsp">Login</a>
                    </div>
                </li>
                 <li class="nav-item active"><a class="nav-link" href="add_deliveryperson.jsp">Volunteer Register</a></li>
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
<div class="container">
        <div class="hero-section">
            <h1>CONNECT & CARE</h1>
            <p>Join us in reducing food wastage and promoting sustainable practices.</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="registration-form">
                <h4 class="text-center mb-4">Volunteer Registration</h4>
                <form action="add_deliveryperson" method="post" enctype="multipart/form-data">

                    <div class="form-group">
                        <label for="dname">Volunteer Name</label>
                        <input type="text" id="dname" name="dname" class="form-control" placeholder="Enter name" required>
                    </div>

                    <div class="form-group">
                        <label>Gender</label><br>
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
                        <label for="mail">Email Address</label>
                        <input type="email" id="mail" name="mail" class="form-control" placeholder="Enter email" required>
                    </div>

                    <div class="form-group">
                        <label for="Pass">Password</label>
                        <input type="password" id="Pass" name="Pass" class="form-control" placeholder="Enter password" required>
                    </div>

                    <div class="form-group">
                        <label for="num">Mobile Number</label>
                        <input type="text" id="num" name="num" class="form-control" placeholder="Enter mobile number" required>
                    </div>

                    <!-- Address Input with Autocomplete -->
                    <div class="form-group position-relative">
                        <label for="add">Address</label>
                        <input type="text" id="add" name="add" class="form-control" placeholder="Enter address" autocomplete="off" required>
                        <div id="autocomplete-list" class="autocomplete-suggestions"></div>
                    </div>

                    <!-- Hidden Latitude & Longitude Fields -->
                    <input type="text" id="lat" name="lat">
                    <input type="text" id="lon" name="lon">

                    <!-- Map Preview -->
                    <div id="map"></div>

                    <!-- Profile Picture -->
                    <div class="form-group">
                        <label for="img">Profile Picture</label>
                        <input type="file" id="img" name="img" class="form-control-file" required>
                    </div>

                    <!-- Register Button -->
                    <div class="form-group mt-3">
                        <button type="submit" class="btn btn-success">Register</button>
                    </div>

                </form>
            </div>
        </div>
    </div>
</div>

<!-- Leaflet & Autocomplete JS -->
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

<!-- Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.4.4/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
