<%@ page import="java.sql.*,Connection.DbConnection" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>




<!DOCTYPE html>
<html>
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
        
    
    .name {
        width: 60%;
        margin: 40px auto;
        background-color: #fff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    .name h2 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
    }

    form {
        display: flex;
        flex-direction: column;
    }

    label {
        font-weight: bold;
        margin: 10px 0 5px;
    }

    input, select, textarea {
        padding: 10px;
        border-radius: 5px;
        border: 1px solid #ccc;
        width: 100%;
        box-sizing: border-box;
    }

    textarea {
        resize: vertical;
    }

    input[type="submit"] {
        margin-top: 20px;
        padding: 12px;
        border: none;
        border-radius: 5px;
        background-color: #28a745;
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }

    p {
        font-size: 16px;
        margin-bottom: 15px;
    }

    /* Optional: smaller padding for file input */
    input[type="file"] {
        padding: 3px;
    }

    </style>
     <script src="https://api.tomtom.com/maps-sdk-for-web/cdn/5.x/5.64.0/services/services-web.min.js"></script>
        <script src="js/location.js" ></script>
        <script  src="https://maps.googleapis.com/maps/api/js?key=<%= System.getenv("GOOGLE_MAPS_API_KEY") %>&callback=showlocation"
        type="text/javascript"></script>   

</head>
<body>
      <!-- Navbar -->
   
      <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>
        <%
   
    DbConnection db = new DbConnection();
    Integer id = (Integer) session.getAttribute("U_Id");
    String name = (String) session.getAttribute("User");
   
    ResultSet rs = db.Select("Select * from register where s_no='" + id + "' ");

    if(rs.next()) {
        int donor_id=rs.getInt("s_no");
        String donor_name=rs.getString("fname");
        String donor_num=rs.getString("num");
        String mail_id=rs.getString("Mailid");
        

%>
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
                   
                     <li class="nav-item"><a class="nav-link" href="food_uploaded.jsp">Upload Food</a></li>
                   <li class="nav-item"><a class="nav-link active" href="upload_clothes.jsp">Upload Clothes</a></li>
                      
                       
                  
                   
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
           <h1>Connect & Care</h1>
            <p>Join us in reducing food wastage and promoting sustainable practices.</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>

<div class="name">
    <h2>Clothes Donation Form</h2>
    <form action="upload_clothes" method="post" enctype="multipart/form-data">

        <!-- Hidden fields for donor info -->
        <input type="hidden" name="donorId" value="<%=donor_id%>">
        <input type="hidden" name="donorName" value="<%=donor_name%>">
         <input type="hidden" name="donor_mail" value="<%=mail_id%>">
        
        

        <p>Donor: <b><%=donor_name%></b></p>
        <label for="donor_number">Donor Number</label>
        <input type="text" name="donor_number" value="<%=donor_num%>">

        <label for="clothesType">Type of Clothes</label>
        <select id="clothesType" name="clothesType" required>
            <option value="">--Select Type--</option>
            <option value="Shirts">Shirts</option>
            <option value="Pants">Pants</option>
            <option value="Jackets">Jackets</option>
            <option value="Shoes">Shoes</option>
            <option value="Other">Other</option>
        </select>

        <label for="targetGroup">Gender / Target Group</label>
        <select id="targetGroup" name="targetGroup" required>
            <option value="">--Select--</option>
            <option value="Men">Men</option>
            <option value="Women">Women</option>
            <option value="Children">Children</option>
            <option value="Unisex">Unisex</option>
        </select>

        <label for="size">Size</label>
        <select id="size" name="size" required>
            <option value="">--Select Size--</option>
            <option value="S">S</option>
            <option value="M">M</option>
            <option value="L">L</option>
            <option value="XL">XL</option>
            <option value="XXL">XXL</option>
        </select>

        <label for="condition">Condition</label>
        <select id="condition" name="condition" required>
            <option value="">--Select Condition--</option>
            <option value="New">New</option>
            <option value="Gently Used">Gently Used</option>
            <option value="Used">Used</option>
        </select>

        <label for="color">Color (Optional)</label>
        <input type="text" id="color" name="color">

        <label for="brand">Brand (Optional)</label>
        <input type="text" id="brand" name="brand">

        <label for="description">Description / Details</label>
        <textarea id="description" name="description" rows="4"></textarea>

        <label for="quantity">Quantity</label>
        <input type="number" id="quantity" name="quantity" min="1" required>

        <label for="address">Address:</label>
         <input type="text" id="loc1" name="address" required><br>
    
        <input type="hidden" id="lat" name="lat">
        <input type="hidden" id="long" name="long">
    
        <label for="image">Upload Image</label>
        <input type="file" id="image" name="image" accept="image/*">

        <input type="submit" value="Upload Clothes">
    </form>
          <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
        <%
    } // End of while(rs.next())
    db.close();
%>

</div>
</body>
</html>

