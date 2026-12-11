<%@ page import="java.sql.*, Connection.DbConnection" %>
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
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome -->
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
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Accounts</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="Orphanage_Add_Account.jsp">Add Accounts</a>
                             <a class="dropdown-item" href="Orphan_View_Account.jsp">View Accounts</a>
                           
                        </div>
                    </li>
                    
                    <li class="nav-item "><a class="nav-link" href="requested_details.jsp">QR</a></li>
                    <li class="nav-item "><a class="nav-link" href="orphan_request.jsp">Requests</a></li>
                    <li class="nav-item "><a class="nav-link active" href="view_orphanage_reqs.jsp">View Req</a></li>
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

    <!-- Table Section -->
   <div class="container table-container mt-5">
    <h3 class="text-center text-primary mb-4">My Requests Summary</h3>
    <table class="table table-hover table-striped table-bordered shadow-sm">
        <thead class="thead-dark">
            <tr>
                <th scope="col">Request ID</th>
                <th scope="col">Status</th>
                <th scope="col">Item / Payment Details</th>
            </tr>
        </thead>
        <tbody>
            <%
                Integer orphanId = (Integer) session.getAttribute("U_Id");
                DbConnection db = new DbConnection();
                String query = "SELECT * FROM orphan_requests WHERE orphan_id='" + orphanId + "' ORDER BY request_date DESC";
                ResultSet rs = db.Select(query);

                while (rs.next()) {
                    int reqId = rs.getInt("request_id");
                    String status = rs.getString("status");
            %>
            <tr>
                <td class="align-middle"><strong><%= reqId %></strong></td>
                <td class="align-middle">
                    <% if ("NO".equals(status)) { %>
                        <span class="badge badge-warning p-2">Pending</span>
                    <% } else { %>
                        <span class="badge badge-success p-2">Completed</span>
                    <% } %>
                </td>
                <td>
                    <div class="details-box p-3 bg-light rounded">
                        <%
                            boolean hasContent = false;

                            // 1?? ITEM DONATIONS
                            DbConnection dbItem = new DbConnection();
                            ResultSet rsItem = dbItem.Select("SELECT * FROM donor_item_donations WHERE request_id=" + reqId);
                            if (rsItem.next()) {
                                hasContent = true;
                        %>
                        <div class="mb-3">
                            <span class="section-title text-primary"><i class="fas fa-gift"></i> Item Donation</span>
                            <div class="mt-2 ml-2">
                                <strong>Donor Name:</strong> <%= rsItem.getString("donor_name") %><br>
                                <strong>Email:</strong> <%= rsItem.getString("donor_email") %><br>
                                <strong>Item:</strong> <%= rsItem.getString("item_sent") %><br>
                                <strong>Description:</strong> <%= rsItem.getString("item_description") %><br>
                                <strong>Target Audience:</strong> <%= rsItem.getString("target_audience") %><br>
                                <strong>Urgency Level:</strong> <%= rsItem.getString("urgency_level") %><br>
                                <strong>Donated Date:</strong> <%= rsItem.getString("donated_date") %><br>
                                
                               
                            </div>
                        </div>
                        <hr class="my-2">
                        <%
                            }
                            rsItem.close();

                            // 2?? TRANSACTION DETAILS
                            DbConnection dbTrans = new DbConnection();
                            ResultSet rsTrans = dbTrans.Select("SELECT * FROM donor_transactions WHERE request_id=" + reqId);
                            if (rsTrans.next()) {
                                hasContent = true;
                        %>
                        <div>
                            <span class="section-title text-success"><i class="fas fa-credit-card"></i> Payment Transaction</span>
                            <div class="mt-2 ml-2">
                                <strong>Transaction ID:</strong> <%= rsTrans.getString("trans_id") %><br>
                                <strong>Donor Name:</strong> <%= rsTrans.getString("donor_name") %><br>
                                <strong>Email:</strong> <%= rsTrans.getString("donor_email") %><br>
                                <strong>Amount:</strong> <%= rsTrans.getString("amount") %><br>
                                <strong>Transaction Date:</strong> <%= rsTrans.getString("trans_date") %>
                            </div>
                        </div>
                        <%
                            }
                            rsTrans.close();

                            if (!hasContent) {
                                out.print("<span class='text-muted'>No donation or payment record yet.</span>");
                            }
                        %>
                    </div>
                </td>
            </tr>
            <%
                }
                rs.close();
            %>
        </tbody>
    </table>
</div>

<!-- Custom CSS -->



    <!-- Footer -->
    
    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    