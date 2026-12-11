
<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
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

        <style>
            body {
                background-color: #f0f3f4;
                color: #333;
                font-family: 'Arial', sans-serif;
            }
            /* Navbar */
            .navbar {
                background-color: #333;
            }
            .navbar-nav .nav-item {
                margin: 0 15px; /* More spacing between items */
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
            .donation-process .col-md-6 {
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
            }
            .donation-process ul {
                list-style-type: none;
                padding: 0;
                text-align: left;
                margin-top: 30px;
            }
            .donation-process ul li {
                padding: 10px 0;
                border-bottom: 1px solid #ddd;
                font-size: 1.1em;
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
            .faq-section ul {
                list-style-type: none;
                padding: 0;
            }
            .faq-section ul li {
                padding: 10px 0;
                border-bottom: 1px solid #ddd;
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
        </style>
    </head>
    <body>
        <style>

            /* Form container style */
            .registration-form {
                margin-top: 50px;
                padding: 30px;
                background: #ffffff;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                margin-bottom: 8%;
                max-width: 600px;
                margin-left: auto;
                margin-right: auto;
            }

            /* Form title */
            .registration-form h4 {
                color: #4CAF50;
                font-weight: bold;
                margin-bottom: 30px;
                text-align: center;
            }

            /* Table styling for form elements */
            .registration-form table {
                width: 100%;
                border-collapse: collapse;
            }

            .registration-form table td {
                padding: 10px;
                font-size: 1.1em;
            }

            .registration-form table input {
                width: 100%;
                padding: 10px;
                font-size: 1em;
                border: 1px solid #ddd;
                border-radius: 5px;
                margin-top: 5px;
                transition: all 0.3s ease;
            }

            .registration-form table input:focus {
                border-color: #4CAF50;
                outline: none;
                box-shadow: 0 0 5px rgba(76, 175, 80, 0.6);
            }

            .registration-form table tr td:first-child {
                font-weight: bold;
            }

            /* Button styling */
            .registration-form button {
                background-color: #4CAF50;
                color: #fff;
                padding: 12px 30px;
                font-size: 1.2em;
                border: none;
                border-radius: 5px;
                margin-top: 20px;
                width: 100%;
                transition: background-color 0.3s;
            }

            .registration-form button:hover {
                background-color: #45a049;
                cursor: pointer;
            }

            .registration-form button:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(76, 175, 80, 0.6);
            }
        </style>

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
                    <li class="nav-item"><a class="nav-link" href="user_home.jsp">Home</a></li>
                   
                     <li class="nav-item"><a class="nav-link active" href="food_uploaded.jsp">Upload Food</a></li>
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
        <div class="container">
            <div class="hero-section">
                <h1>CONNECT & CARE</h1>
                <p>Join us in reducing food wastage and promoting sustainable practices.</p>
                <button class="cta-button" onclick="displayAlert()">Get Started</button>
            </div>
        </div>


        <!-- Favicons -->
        <link href="img/favicon.png" rel="icon">
        <link href="img/apple-touch-icon.png" rel="apple-touch-icon">

        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700" rel="stylesheet">

        <!-- Bootstrap CSS File -->
        <link href="lib/bootstrap/css/bootstrap.min.css" rel="stylesheet">

        <!-- Libraries CSS Files -->
        <link href="lib/font-awesome/css/font-awesome.min.css" rel="stylesheet">
        <link href="lib/animate/animate.min.css" rel="stylesheet">
        <link href="lib/ionicons/css/ionicons.min.css" rel="stylesheet">
        <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

        <!-- Main Style sheet File -->
        <link href="css/style.css" rel="stylesheet">
        <script src="https://api.tomtom.com/maps-sdk-for-web/cdn/5.x/5.64.0/services/services-web.min.js"></script>
        <!--[if lte IE 8]><link rel="stylesheet" href="css/ie/v8.css" /><![endif]-->
        <!--[if lte IE 9]><link rel="stylesheet" href="css/ie/v9.css" /><![endif]-->
        <script>
                function Hide()
                {
                    document.getElementById("test").style.display = "none";
                }
        </script>   
    </head>


    <script type="text/javascript">
        var map = null;
        var latLong = null;
        function showlocation() {
            // One-shot position request.
            navigator.geolocation.getCurrentPosition(callback);
        }

        function callback(position) {

            var lat = position.coords.latitude;
            var lon = position.coords.longitude;
            document.getElementById("lat").value = lat;
            document.getElementById("lan").value = lon;

            latLong = new google.maps.LatLng(lat, lon);

            var latlng = new google.maps.LatLng(lat, lon);
            var geocoder = new google.maps.Geocoder();
            geocoder.geocode
                    ({'latLng': latlng},
                            function (results, status)
                            {
                                var add = document.getElementById("loc1").value = results[0].formatted_address;
                                alert(add);
                            });
            var addr = document.getElementById("loc1").value;
            if (addr === '' || addr === null || addr === undefined) {
                tt.services.reverseGeocode({key: "1MmbJI1SBWF7Yht63JQXbpE5Yp5BvAge", position: latLong})

                        .go()
                        .then(function (results) {
                            // alert("success");
                            var add = document.getElementById("loc1").value = results.addresses[0].address.freeformAddress;
                            //alert(add); 
                            //alert(results.addresses[0].address.freeformAddress);
                        });
                initMap();
            }
        }
        function initMap() {
            var mapOptions = {
                center: latLong,
                zoom: 8,
                mapTypeId: google.maps.MapTypeId.ROADMAP
            };
            map = new google.maps.Map(document.getElementById("map-canvas"),
                    mapOptions);
            var marker = new google.maps.Marker({
                position: latLong
            });

            marker.setMap(map);
            map.setZoom(8);
            map.setCenter(marker.getPosition());
        }

        //   google.maps.event.addDomListener(window, 'load', initMap);
    </script>

    <script>
        $(document).ready(function () {
            $('.popup-with-zoom-anim').magnificPopup({
                type: 'inline',
                fixedContentPos: false,
                fixedBgPos: true,
                overflowY: 'auto',
                closeBtnInside: true,
                preloader: false,
                midClick: true,
                removalDelay: 300,
                mainClass: 'my-mfp-zoom-in'
            });

        });
    </script>



    <%
        DbConnection db = new DbConnection();
        Integer id = (Integer) session.getAttribute("U_Id");
        String name = (String) session.getAttribute("User");
        session.setAttribute("U_Id", id);
        session.setAttribute("User", name);
        ResultSet rs = db.Select("Select * from register where s_no='" + id + "' ");


    %>
    <br>
    <%      while (rs.next()) {
    %>
    <!-- /Header -->

    <div class="container">
        <div class="registration-form">

            <form action="food_upload" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">
                <center><h4>FOOD DETAILS UPLOAD</h4><br>
                    <br>

                    <table border="3">

                        <tr><td>DONOR NAME</td></td><td><input type="text" value="<%=rs.getString("fname")%>" id="A_Name" name="f_name" style="width: 204px;" readonly /></td></tr>
                        <tr><td>MAIL ID</td><td><input type="text" value="<%=rs.getString("Mailid")%>" id="S_Name" name="Mail_id" style="width: 204px;" readonly /></td></tr>  
                        <tr><td>MOBILE NO</td><td><input type="text" value="<%=rs.getString("num")%>" id="S_Number" name="number" style="width: 204px;" readonly /></td></tr>     
                        <tr><td>CURRENT  LOCATION </td><td><input  type="text" value="" id="loc1" name="loc1" style="width: 350px;" readonly></td></tr>
                        <input type="hidden" value="" id="lat" name="lat" style="width: 204px;" readonly>
                        <input type="hidden" value="" id="lan" name="lan" style="width: 204px;" readonly>
                        <div class="container">
                            <div class="footer-text">
                                    <center>	<script  src="https://maps.googleapis.com/maps/api/js?key=<%= System.getenv("GOOGLE_MAPS_API_KEY") %>&callback=showlocation"
                                        type="text/javascript"></script></center>
                            </div>
                        </div>
                        <a href="#home" id="toTop" class="scroll" style="display: block;"> <span id="toTopHover" style="opacity: 1;"> </span></a>
                        </div>
                        </div>   

                        <tr><td>FOOD TYPE </td><td>
                                <select name="FTYPE" id="F_Type" style="width: 204px;" >
                                    <option value="Select">FOOD TYPE</option>
                                    <option value="FAST FOOD">FAST FOOD</option>
                                    <option value="JUNK FOOD">JUNK FOOD</option>
                                </select>                                                                    
                            </td>                                            
                        </tr>
                        <tr><td>FOOD ITEM </td><td>
                                <select name="fitem" id="fitem" style="width: 204px;" >
                                    <option value="Select">FOOD ITEM </option>
                                    <option value="Veg">VEG</option>
                                    <option value="Non-Veg">NON-VEG</option>
                                </select>                                                                    
                            </td>                                            
                        </tr>
                        <td>EXPECTED EXPIRY DATE & TIME</td>
    <td>
        <input type="datetime-local" name="expiry_datetime" 
               style="width: 204px;" required>
    </td>

                        <tr><td>FOOD IMAGE </td><td><input type="file" value="" id="Image" name="Image" style="width: 250px;"></td></tr>

                    </table>
                    <br>
                    <input type="submit" value="UPLOAD" > 
                </center>
            </form>     

            </section>
            </center>   
        </div>
    </div>	
</div>
<%
    }
%>
<br>
<!-- Footer -->
<div id="footer">
    <div class="container">
        <script>
                    function number(e)
                    {
                        var unicode = e.charCode ? e.charCode : e.keyCode
                        if (unicode !== 8)
                        {
                            if (unicode < 48 || unicode > 57)
                                return false
                        }
                    }
        </script>

        <script>
            function Validate_Data(f)
            {
                var number = "/^[a-zA-Z ]+$/";
                var charreg = ""
                var numreg = "";
                var area = document.getElementById("area").value;
                if (area == "")
                {
                    alert('Enter Area should not be empty');
                    return false;
                }
                if (!area.match(/^[a-zA-Z ]+$/))
                {
                    alert("Area field should be in Character")
                    return false;
                }
                var rent = document.getElementById("rent").value;
                if (rent == "")
                {
                    alert('Enter Rent number');
                    return false;
                }
                if (!rent.match(/^[0-9]+$/))
                {
                    alert(" Rent only number can be enter")
                    return false;
                }
                var adv = document.getElementById("adv").value;

                if (adv == "")
                {
                    alert("enter the Advance Amount");
                    return false;
                }
                if (!adv.match(/^[0-9]+$/))
                {
                    alert(" Advance only number can be enter")
                    return false;
                }
                var str = document.getElementById("str").value;
                if (str == "")
                {
                    alert('Enter Street Name');
                    return false;
                }
                if (!str.match(/^[a-zA-Z]+$/))
                {
                    alert("Street field should be in Alphabet")
                    return false;
                }
                var cit = document.getElementById("cit").value;
                if (cit == "")
                {
                    alert('City Cannot Be Empty');
                    return false;
                }
                if (!cit.match(/^[a-zA-Z]+$/))
                {
                    alert("City field should be in Alphabet")
                    return false;
                }
                var H_No = document.getElementById("H_No").value;
                if (H_No == "")
                {
                    alert('House Number Cannot Be Empty');
                    return false;
                }
                var ge = document.getElementById("F_Type").value;
                if (ge == "Select")
                {
                    alert('Please Select Flat OR House Type');
                    return false;
                }
                var Image = document.getElementById("Image").value;
                if (Image == "")
                {
                    alert('Please Select Image');
                    return false;
                }
                return true;
            }

        </script>
    </div>
</div>



<!-- JavaScript and jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script>
                    function displayAlert() {
                        alert("You are getting started with Food Wastage Management. Thank you for joining!");
                    }
</script>
</body>
</html>
