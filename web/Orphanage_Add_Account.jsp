<%@ page import="java.sql.*,Connection.DbConnection" %>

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
            font-size: 1.1em;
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
</head>
<style>
    form#addAccountForm {
        max-width: 480px;
        margin: 40px auto;
        padding: 30px 25px;
        background: #ffffff;
        border-radius: 10px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    /* Spacing between fields */
    .formbold-mb-3 {
        margin-bottom: 20px;
    }

    /* Labels */
    .formbold-form-label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        font-size: 1rem;
        color: #333333;
    }

    /* Input fields and selects */
    .formbold-form-input {
        width: 100%;
        padding: 12px 15px;
        font-size: 1rem;
        border: 2px solid #ddd;
        border-radius: 8px;
        outline-offset: 2px;
        transition: border-color 0.3s ease;
        box-sizing: border-box;
    }

    .formbold-form-input:focus {
        border-color: #4f46e5; /* Indigo-ish color */
        box-shadow: 0 0 6px rgba(79, 70, 229, 0.3);
    }

    /* Placeholder styling */
    .formbold-form-input::placeholder {
        color: #aaa;
        font-style: italic;
    }

    /* Submit button */
    .formbold-btn {
        background-color: #4f46e5;
        color: white;
        padding: 14px 20px;
        font-size: 1.1rem;
        font-weight: 700;
        border: none;
        border-radius: 10px;
        cursor: pointer;
        width: 100%;
        transition: background-color 0.3s ease;
    }

    .formbold-btn:hover {
        background-color: #4338ca;
    }

    /* Responsive tweaks */
    @media (max-width: 520px) {
        form#addAccountForm {
            margin: 20px;
            padding: 20px;
        }
    }
</style>

<body>
     <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
               
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link" href="Orphanage_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Items</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_extrafood.jsp">Donor Food Details</a>
                             <a class="dropdown-item" href="view_extrafood.jsp">Hotel Food Details</a>
                             <a class="dropdown-item" href="view_clothes.jsp">Donor Cloth Details</a>
                        </div>
                    </li>
                     <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Add Review</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="review_user.jsp">Donor Food Review</a>
                             <a class="dropdown-item" href="review_usercloth.jsp">Donor Cloth Review</a>
                            <a class="dropdown-item" href="review_hotel.jsp">Hotel Review</a>
                        </div>
                    </li>
                     <li class="nav-item dropdown">
                        <a class="nav-link active dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Accounts</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="Orphanage_Add_Account.jsp">Add Accounts</a>
                             <a class="dropdown-item" href="Orphan_View_Account.jsp">View Accounts</a>
                           
                        </div>
                    </li>
                    
                    <li class="nav-item "><a class="nav-link" href="requested_details.jsp">QR</a></li>
                    <li class="nav-item "><a class="nav-link" href="orphan_request.jsp">Requests</a></li>
                    <li class="nav-item "><a class="nav-link" href="view_orphanage_reqs.jsp">View Req</a></li>
                        <li class="nav-item "><a class="nav-link" href="orphan_query.jsp">Query</a></li> 
                         <li class="nav-item">
                        <a class="nav-link" href="index.jsp">Logout</a>
                    </li>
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
    Integer Orphan_id = (Integer) session.getAttribute("U_Id");
    String Orphan_name = (String) session.getAttribute("User");
   

    ResultSet rs = db.Select("SELECT * FROM orphanage_reg WHERE s_no='" + Orphan_id + "'");
    String Orphan_mail = "";
    if (rs.next()) {
        Orphan_mail = rs.getString("Mailid"); // adjust column name if different
    }
%>

<h2 class="header-title"><center><u>Add Your Account</u></center></h2>
<div class="formbold-main-wrapper">
    <div class="formbold-form-wrapper">
        <form id="addAccountForm" action="Orphan_add_account" method="POST" >
            
            <!-- Card Type -->
             <!-- Hidden Fields -->
            <input type="hidden" id="donor_id" name="Orphan_id" value="<%=Orphan_id%>">
            <input type="hidden" id="donor_name" name="Orphan_name" value="<%=Orphan_name%>">
            <input type="hidden" id="donor_email" name="Orphan_mail" value="<%=Orphan_mail%>">
            <div class="formbold-mb-3">
                <label for="cardType" class="formbold-form-label">Card Type:</label>
                <select class="formbold-form-input" name="Card_Type" id="cardType" required>
                    <option value="Credit">Credit</option>
                    <option value="Debit">Debit</option>
                </select>
            </div>

            <!-- Card Brand -->
            <div class="formbold-mb-3">
                <label for="cards" class="formbold-form-label">Card Brand:</label>
                <select class="formbold-form-input" name="cards" id="cards" required>
                    <option value="">Select Card Type</option>
                    <option value="American Exp">American Express</option>
                    <option value="discover">Discover</option>
                    <option value="visa">Visa</option>
                    <option value="diners">Diners</option>
                    <option value="mastercard">MasterCard</option>
                    <option value="Rupay">Rupay</option>
                    <option value="maestro">Maestro</option>
                </select>
            </div>

            <!-- Cardholder Name -->
            <div class="formbold-mb-3">
                <label for="name" class="formbold-form-label">Cardholder Name:</label>
                <input type="text" id="name" name="Cardholder_Name" placeholder="Enter Cardholder Name" class="formbold-form-input" maxlength="20" required>
            </div>

            <!-- Card Number -->
            <div class="formbold-mb-3">
                <label for="cardnumber" class="formbold-form-label">Card Number:</label>
                <input type="text" id="cardnumber" name="Card_Number" placeholder="**** **** **** ****" class="formbold-form-input" required>
            </div>

            <!-- Expiration Date -->
            <div class="formbold-mb-3">
                <label for="expirationdate" class="formbold-form-label">Expiration Date (mm/yy):</label>
                <input type="text" id="expirationdate" name="Expire_Date" placeholder="MM/YY" class="formbold-form-input" required>
            </div>

            <!-- Security Code (CVV) -->
            <div class="formbold-mb-3">
                <label for="securitycode" class="formbold-form-label">Security Code (CVV):</label>
                <input type="text" id="securitycode" name="Cvv" pattern="[0-9]*" inputmode="numeric" class="formbold-form-input" required>
            </div>

            <!-- Set PIN Number -->
            <div class="formbold-mb-3">
                <label for="Pin" class="formbold-form-label">Set PIN Number:</label>
                <input type="password" id="Pin" name="Pin" class="formbold-form-input" required>
            </div>

           
            

            <!-- Submit Button -->
            <button type="submit" class="formbold-btn">Add Account</button>
        </form>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>