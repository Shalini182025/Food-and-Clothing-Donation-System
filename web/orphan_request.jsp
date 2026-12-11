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
                    <li class="nav-item "><a class="nav-link active" href="orphan_request.jsp">Requests</a></li>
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
            <h1>CONNECT & CARE</h1>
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

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
  body {
    background-color: #f5f6fa;
    font-family: "Poppins", sans-serif;
  }

  .request-card {
    max-width: 700px;
    margin: 50px auto;
    border: none;
    border-radius: 16px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
    background-color: #fff;
  }

  .request-card .card-header {
    background: linear-gradient(135deg, #28a745, #3ecf8e);
    color: #fff;
    text-align: center;
    padding: 20px;
    border-radius: 16px 16px 0 0;
  }

  .form-control, .form-select {
    border-radius: 10px;
    box-shadow: none;
    border: 1px solid #dce1e7;
  }

  .form-control:focus, .form-select:focus {
    border-color: #28a745;
    box-shadow: 0 0 0 0.1rem rgba(40,167,69,0.2);
  }

  .section-box {
    background-color: #f8f9fa;
    border: 1px solid #e3e6ea;
    border-radius: 12px;
    padding: 15px;
    margin-bottom: 20px;
  }

  label {
    font-weight: 500;
  }

  .btn-success {
    background-color: #28a745;
    border: none;
    border-radius: 8px;
    padding: 10px 25px;
    font-weight: 500;
    transition: all 0.2s ease-in-out;
  }

  .btn-success:hover {
    background-color: #23963c;
    transform: scale(1.03);
  }
</style>
 

<div class="card request-card">
  <div class="card-header">
    <h4 class="mb-0">Orphan Request Form</h4>
  </div>
  <div class="card-body p-4">
    <form id="addRequestForm" action="Orphan_request_items" method="post" onsubmit="return Validate_Request();">

      <input type="hidden" name="Orphan_id" value="<%=Orphan_id%>">
      <input type="hidden" id="orphanName" name="Orphan_name" value="<%=Orphan_name%>">
      <input type="hidden" id="orphanMail" name="Orphan_mail" value="<%=Orphan_mail%>">

      <!-- Request Type -->
      <div class="mb-3">
        <label class="form-label fw-semibold">Select Request Type:</label><br>
        <div class="form-check form-check-inline">
          <input type="checkbox" id="request_items" class="form-check-input" onchange="toggleFields()">
          <label class="form-check-label" for="request_items">Request Items</label>
        </div>
        <div class="form-check form-check-inline">
          <input type="checkbox" id="request_payment" class="form-check-input" onchange="toggleFields()">
          <label class="form-check-label" for="request_payment">Request Payment</label>
        </div>
      </div>

      <!-- Item Fields -->
      <div id="item_fields" class="section-box" style="display:none;">
        <h6 class="text-success fw-semibold mb-3">Item Request Details</h6>

        <div class="mb-3">
          <label class="form-label">Category</label>
          <select name="category" class="form-select" id="category">
            <option value="">--Select Category--</option>
            <option value="Education">Education Kits</option>
            <option value="Sports">Sports Kits</option>
            <option value="Groceries">Groceries</option>
            <option value="Others">Others</option>
          </select>
        </div>

        <div class="mb-3">
          <label class="form-label">Item Description</label>
          <textarea name="description" class="form-control" id="description" rows="3" placeholder="Describe the requested items..."></textarea>
        </div>

        <div class="mb-3">
          <label class="form-label">Target Audience</label>
          <input type="text" name="target_audience" class="form-control" id="target_audience" placeholder="e.g., Children aged 6?10">
        </div>

        <div class="mb-3">
          <label class="form-label">Urgency Level</label>
          <select name="urgency" class="form-select" id="urgency">
            <option value="">--Select Urgency--</option>
            <option value="Low">Low</option>
            <option value="Medium">Medium</option>
            <option value="High">High</option>
          </select>
        </div>
      </div>

      <!-- Payment Fields -->
      <div id="payment_fields" class="section-box" style="display:none;">
        <h6 class="text-success fw-semibold mb-3">Payment Request Details</h6>

        <div class="mb-3">
          <label class="form-label">Requested Amount (?)</label>
          <input type="number" name="requested_amount" class="form-control" id="requested_amount" placeholder="Enter requested amount">
        </div>

        <div class="mb-3">
          <label class="form-label">Payment Purpose / Note</label>
          <textarea name="payment_note" class="form-control" id="payment_note" rows="2" placeholder="Describe purpose of this payment"></textarea>
        </div>
      </div>

      <!-- Common Fields -->
      <div class="mb-3">
        <label class="form-label">Address</label>
        <input type="text" id="loc1" name="address" class="form-control" placeholder="Enter address" required>
        <input type="hidden" id="lat" name="lat">
        <input type="hidden" id="long" name="long">
      </div>

      <div class="mb-4">
        <label class="form-label">Contact Number</label>
        <input type="text" name="contact_number" class="form-control" id="contact_number" placeholder="Enter contact number" required>
      </div>
      
      <div class="text-center">
        <button type="submit" class="btn btn-success">
          <i class="bi bi-send"></i> Send Request
        </button>
      </div>
    </form>
  </div>
</div>

<!-- Bootstrap Icons (optional) -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<script src="https://cdn.jsdelivr.net/npm/web3@1.3.6/dist/web3.min.js"></script>
<script type="text/javascript">
document.addEventListener("DOMContentLoaded", function () {
    var web3;
    var contract;

    function initWeb3() {
        if (typeof window.ethereum === "undefined") {
            alert("?? Please install MetaMask first!");
            return;
        }

        web3 = new Web3(window.ethereum);
        window.ethereum.enable().then(function () {
            var contractAddress = "0xF6324c7E3c4DBcA400648eAEc107FD7F0f4bd5D5"; // your contract address

            var abi = [{"anonymous":false,"inputs":[{"indexed":false,"internalType":"uint256","name":"requestId","type":"uint256"},{"indexed":false,"internalType":"string","name":"orphanName","type":"string"},{"indexed":false,"internalType":"string","name":"category","type":"string"},{"indexed":false,"internalType":"string","name":"urgency","type":"string"},{"indexed":false,"internalType":"bool","name":"isPaymentRequest","type":"bool"},{"indexed":false,"internalType":"address","name":"requester","type":"address"}],"name":"RequestCreated","type":"event"},{"inputs":[{"internalType":"string","name":"_orphanName","type":"string"},{"internalType":"string","name":"_category","type":"string"},{"internalType":"string","name":"_description","type":"string"},{"internalType":"string","name":"_urgency","type":"string"},{"internalType":"string","name":"_addressInfo","type":"string"},{"internalType":"string","name":"_contactNumber","type":"string"},{"internalType":"uint256","name":"_requestedAmount","type":"uint256"},{"internalType":"bool","name":"_isPaymentRequest","type":"bool"}],"name":"addRequest","outputs":[],"stateMutability":"nonpayable","type":"function"},{"inputs":[{"internalType":"uint256","name":"_requestId","type":"uint256"}],"name":"getRequest","outputs":[{"internalType":"string","name":"orphanName","type":"string"},{"internalType":"string","name":"category","type":"string"},{"internalType":"string","name":"description","type":"string"},{"internalType":"string","name":"urgency","type":"string"},{"internalType":"string","name":"addressInfo","type":"string"},{"internalType":"string","name":"contactNumber","type":"string"},{"internalType":"uint256","name":"requestedAmount","type":"uint256"},{"internalType":"bool","name":"isPaymentRequest","type":"bool"},{"internalType":"address","name":"requester","type":"address"}],"stateMutability":"view","type":"function"},{"inputs":[],"name":"getTotalRequests","outputs":[{"internalType":"uint256","name":"","type":"uint256"}],"stateMutability":"view","type":"function"},{"inputs":[],"name":"requestCount","outputs":[{"internalType":"uint256","name":"","type":"uint256"}],"stateMutability":"view","type":"function"},{"inputs":[{"internalType":"uint256","name":"","type":"uint256"}],"name":"requests","outputs":[{"internalType":"string","name":"orphanName","type":"string"},{"internalType":"string","name":"category","type":"string"},{"internalType":"string","name":"description","type":"string"},{"internalType":"string","name":"urgency","type":"string"},{"internalType":"string","name":"addressInfo","type":"string"},{"internalType":"string","name":"contactNumber","type":"string"},{"internalType":"uint256","name":"requestedAmount","type":"uint256"},{"internalType":"bool","name":"isPaymentRequest","type":"bool"},{"internalType":"address","name":"requester","type":"address"}],"stateMutability":"view","type":"function"}];
            contract = new web3.eth.Contract(abi, contractAddress);
            console.log("? Connected to contract:", contractAddress);
            displayRequests();
        });
    }

    function addRequestToBlockchain(callback) {
        web3.eth.getAccounts(function (err, accounts) {
            if (err) {
                alert("MetaMask error! Please check your wallet.");
                return;
            }

            var account = accounts[0];
            var orphanName = document.getElementById("orphanName").value;
            var category = document.getElementById("category").value;
            var description = document.getElementById("description").value;
            var urgency = document.getElementById("urgency").value;
            var addressText = document.getElementById("loc1").value;
            var contactNumber = document.getElementById("contact_number").value;
            var requestedAmount = parseInt(document.getElementById("requested_amount").value) || 0;
            var isPaymentRequest = document.getElementById("requested_amount").checked;

            console.log("? Sending transaction from:", account);

            contract.methods.addRequest(
                orphanName,
                category,
                description,
                urgency,
                addressText,
                contactNumber,
                requestedAmount,
                isPaymentRequest
            ).send({ from: account })
            .once("transactionHash", function (hash) {
                console.log("? Transaction sent. Waiting for confirmation...");
            })
            .once("receipt", function (receipt) {
                console.log("? Request stored on blockchain:", receipt);
                alert("? Blockchain transaction confirmed!");
                if (callback) {
                    callback(); // Submit the form after success
                }
            })
            .on("error", function (error) {
                console.error("? Blockchain error:", error);
                alert("Transaction failed. Please check the console.");
            });
        });
    }
    
    function displayRequests() {
    contract.methods.requestCount().call(function (err, count) {
        if (err) {
            console.error("Error getting request count:", err);
            return;
        }

        var container = document.getElementById("requestContainer");
        container.innerHTML = "";

        if (count == 0) {
            container.innerHTML = "<p>No requests found on blockchain.</p>";
            return;
        }

        for (var i = 1; i <= count; i++) {
            (function (index) {
                contract.methods.getRequest(index).call(function (err, request) {
                    if (!err && request.orphanName) {
                        var card = document.createElement("div");
                        card.className = "request-card";
                        card.style.border = "1px solid #ccc";
                        card.style.borderRadius = "10px";
                        card.style.padding = "15px";
                        card.style.marginBottom = "10px";
                        card.style.background = "#f8f9fa";

                        card.innerHTML =
                            "<h4>Request ID: " + index + "</h4>" +
                            "<p><b>Name:</b> " + request.orphanName + "</p>" +
                            "<p><b>Category:</b> " + request.category + "</p>" +
                            "<p><b>Description:</b> " + request.description + "</p>" +
                            "<p><b>Urgency:</b> " + request.urgency + "</p>" +
                            "<p><b>Requested Amount:</b> " + request.requestedAmount + " wei</p>" +
                            "<p><b>Address:</b> " + request.addressInfo + "</p>" +
                            "<p><b>Contact:</b> " + request.contactNumber + "</p>" +
                            
                            "<p><b>Requester:</b> " + request.requester + "</p>";

                        container.appendChild(card);
                    }
                });
            })(i);
        }
    });
}

    

    var form = document.getElementById("addRequestForm");
    if (form) {
        form.addEventListener("submit", function (event) {
            event.preventDefault(); // Stop normal form submit
            addRequestToBlockchain(function () {
                console.log("? Submitting form to servlet...");
                form.submit(); // Continue to servlet after blockchain confirmation
            });
        });
    }

    initWeb3();
});
</script>


<div id="requestContainer" style="margin:20px;"></div>


<script>
function Validate_Request() {
    // Category
    var category = document.getElementById("category").value.trim();
    if (category === "") {
        alert("Please select a category.");
        return false;
    }

    // Description
    var description = document.getElementById("description").value.trim();
    if (description === "") {
        alert("Please enter item description.");
        return false;
    }

    // Target Audience
    var target = document.getElementById("target_audience").value.trim();
    if (target === "") {
        alert("Please enter the target audience.");
        return false;
    }

    // Urgency
    var urgency = document.getElementById("urgency").value.trim();
    if (urgency === "") {
        alert("Please select urgency level.");
        return false;
    }

    // Address
    var address = document.getElementById("loc1").value.trim();
    if (address === "") {
        alert("Please enter your address.");
        return false;
    }

    // Contact Number
    var contact = document.getElementById("contact_number").value.trim();
    var contactPattern = /^[6-9][0-9]{9}$/;
    if (!contactPattern.test(contact)) {
        alert("Contact number must be 10 digits and start with 6, 7, 8, or 9.");
        return false;
    }

    return true; // All validations passed
}

function toggleFields() {
    var itemsChecked = document.getElementById("request_items").checked;
    var paymentChecked = document.getElementById("request_payment").checked;

    document.getElementById("item_fields").style.display = itemsChecked ? "block" : "none";
    document.getElementById("payment_fields").style.display = paymentChecked ? "block" : "none";
}

function Validate_Request() {
    var itemsChecked = document.getElementById("request_items").checked;
    var paymentChecked = document.getElementById("request_payment").checked;

    if (!itemsChecked && !paymentChecked) {
        alert("Please select at least one request type.");
        return false;
    }

    // Validate Item Fields if checked
    if (itemsChecked) {
        var category = document.getElementById("category").value.trim();
        var description = document.getElementById("description").value.trim();
        var target = document.getElementById("target_audience").value.trim();
        var urgency = document.getElementById("urgency").value.trim();

        if (category === "") { alert("Please select a category."); return false; }
        if (description === "") { alert("Please enter item description."); return false; }
        if (target === "") { alert("Please enter the target audience."); return false; }
        if (urgency === "") { alert("Please select urgency level."); return false; }
    }

    // Validate Payment Fields if checked
    if (paymentChecked) {
        var amount = document.getElementById("requested_amount").value.trim();
        if (amount !== "" && parseFloat(amount) <= 0) {
            alert("Requested amount must be greater than 0.");
            return false;
        }
    }

    // Validate Contact Number
    var contact = document.getElementById("contact_number").value.trim();
    var contactPattern = /^[6-9][0-9]{9}$/;
    if (!contactPattern.test(contact)) {
        alert("Contact number must be 10 digits and start with 6, 7, 8, or 9.");
        return false;
    }

    return true;
}

</script>
<!-- Include web3 -->






<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>