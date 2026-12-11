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
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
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
    <style>
.table-container {
    margin-top: 40px;
    margin-bottom: 80px;
}
.modal-content {
    border-radius: 10px;
}
.modal-header {
    background: #28a745;
    color: white;
}
.btn-payment {
    background-color: #007bff;
    color: white;
}
.btn-payment:hover {
    background-color: #0056b3;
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
                   <li class="nav-item"><a class="nav-link" href="upload_clothes.jsp">Upload Clothes</a></li>
                      
                       
                  
                   
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">Account</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="add_account.jsp">Add Account</a>
                            
                             <a class="dropdown-item" href="view_account.jsp">View Account</a>
                        </div>
                    </li>
                  
                      <li class="nav-item"><a class="nav-link active" href="View_orphanage_req.jsp">Requests</a></li>
                    
                    
                    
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
    <%
    // Get donor info
    DbConnection db1 = new DbConnection();
    Integer donor_id = (Integer) session.getAttribute("U_Id");
    String donor_name = (String) session.getAttribute("User");
    String donor_mail = "";
    String donor_contact = "";
    String fname="";

    ResultSet rs1 = db1.Select("SELECT * FROM register WHERE s_no='" + donor_id + "'");
    if (rs1.next()) {
        donor_mail = rs1.getString("Mailid");
        donor_contact = rs1.getString("num");
        fname=rs1.getString("fname");
        
    }
%>

<div class="container table-container">
    <h2 class="text-center mb-4">Orphanage Requests</h2>
    <table class="table table-bordered table-striped">
        <thead class="thead-dark">
            <tr>
                <th>ID</th>
                <th>Orphanage</th>
                <th>Contact</th>
                <th>Address</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
           DbConnection db = new DbConnection();
    // Fetch requests that have either item or payment pending
    ResultSet rs = db.Select("SELECT * FROM orphan_requests  ORDER BY request_date DESC");

    while (rs.next()) {
        int reqId = rs.getInt("request_id");
        String orphan_name = rs.getString("orphan_name");
        String orphan_email = rs.getString("orphan_email");
        double requestedAmount = rs.getDouble("requested_amount");
        String category = rs.getString("category");
        String desc = rs.getString("item_description");
        String target_audience = rs.getString("target_audience");
        String urgency = rs.getString("urgency_level");
        String contact_number = rs.getString("contact_number");
        String address = rs.getString("address");
        String status = rs.getString("status"); // item status
        String payment_status = rs.getString("payement_status");
        String payment_note=rs.getString("payment_note");// payment status

        // Determine request type
        boolean hasPayment = requestedAmount > 0;
        boolean hasItem = category != null && !category.trim().isEmpty();

        // Show buttons only if the respective action is pending
%>
<tr>
    <td><%= reqId %></td>
    <td><%= orphan_name %></td>
    <td><%= contact_number %></td>
    <td><%= address %></td>
    <td>
        <% if (hasItem && "NO".equals(status)) { %>
            <button class="btn btn-success btn-sm" data-toggle="modal" data-target="#item<%= reqId %>">Send Item</button>
        <% } %>

        <% if (hasPayment && "NO".equals(payment_status)) { %>
            <button class="btn btn-primary btn-sm" data-toggle="modal" data-target="#pay<%= reqId %>">Send Payment</button>
        <% } %>

        <% if ((!hasItem || "Completed".equals(status)) && (!hasPayment || "Completed".equals(payment_status))) { %>
            <span class="text-success">Completed</span>
        <% } %>
    </td>
</tr>

        <!-- Item Modal -->
        <div class="modal fade" id="item<%=reqId%>">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Send Item to <%=orphan_name%></h5>
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                    </div>
                    <form action="Donor_send_item" method="post">
                        <div class="modal-body">
                            <input type="hidden" name="request_id" value="<%=reqId%>">
                            <input type="hidden" name="orphan_id" value="<%=rs.getInt("orphan_id")%>">
                            <input type="hidden" name="orphan_email" value="<%=orphan_email%>">
                            <input type="hidden" name="donor_name" value="<%=donor_name%>">
                            <input type="hidden" name="donor_email" value="<%=donor_mail%>">
                            <input type="hidden" name="donor_name" value="<%=fname%>">  
                            <div class="form-group">
                            <label>Category</label>
                                <input type="text" name="item_sent" value="<%=category%>" class="form-control" required>
                            </div>            
                            <div class="form-group">
                            <label>Item Description</label>
                                <input type="text" name="item_desc" value="<%=desc%>" class="form-control" required>
                            </div>
                             <div class="form-group">
                            <label>Target Audience</label>
                                <input type="text" name="target_audience" value="<%=target_audience%>" class="form-control" required>
                            </div>
                            <div class="form-group">
                            <label>Urgency Level</label>
                                <input type="text" name="urgency_level" value="<%=urgency%>" class="form-control" required>
                            </div>
                            
                            
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-success">Send</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
 <%
    // Get donor info
    DbConnection db2 = new DbConnection();
   

    ResultSet rs5 = db2.Select("SELECT * FROM donor_account WHERE donor_id='" + donor_id + "'and status='YES'");
    String pin="";
    String card_name="";
    int acc_id=0;
    String card_number="";
    if (rs5.next()) {
        pin=rs5.getString("Pin");
        card_name=rs5.getString("Cardholder_Name");
        acc_id=rs5.getInt("acc_id");
        card_number=rs5.getString("Card_number");
    }
        
    
%>
        <!-- Payment Modal -->
        <div class="modal fade" id="pay<%=reqId%>">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title">Send Payment to <%=orphan_name%></h5>
                        <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
                    </div>
                
                    <form action="Donor_send_payment" method="post">
                        <div class="modal-body">
                            <input type="hidden" name="request_id" value="<%=reqId%>">
                            <input type="hidden" name="orphan_id" value="<%=rs.getInt("orphan_id")%>">
                            <input type="hidden" name="orphan_email" value="<%=orphan_email%>">
                            <input type="hidden" name="orphan_name" value="<%=orphan_name%>">
                            <input type="hidden" name="donor_id" value="<%=donor_id%>">
                             <input type="hidden" name="donor_email" value="<%=donor_mail%>">
                             <input type="hidden" name="donor_name" value="<%=fname%>">

                            <div class="form-group">
                                <label>Donor Requested Amount</label>
                                <input type="text" name="amount" class="form-control" value="<%=requestedAmount%>" required>
                            </div>
                             <div class="form-group">
                                <label>Payment Note</label>
                                <input type="text" name="payment_note" value="<%=payment_note%>" class="form-control"   >
                           
                            </div>
                            
                            <div class="form-group">
                                <label>Account Holder Name:</label>
                                <input type="text" name="acc_holder_name" class="form-control" value="<%=card_name%>" maxlength="6" required>
                            </div>
                            <div class="form-group">
                                <label>Card Number</label>
                                <input type="text" name="card_number" class="form-control" value="<%=card_number%>" maxlength="6" required>
                           
                            </div>
                            <div class="form-group">
                                <label>Enter Your PIN</label>
                                <input type="password" name="pin" class="form-control" maxlength="6" required>
                           <input type="hidden" name="acc_id" value="<%=acc_id%>">
                            </div>
                            
                            
                            
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-primary">Confirm Payment</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <% } %>
        </tbody>
    </table>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>
</body>
</html>