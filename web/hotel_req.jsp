<%@ page import="java.sql.ResultSet" %>
<%@ page import="Connection.DbConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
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
            background-color: #eaf7ea;
            color: #333;
            font-family: Arial, sans-serif;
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
    <!-- Navbar -->
    <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Admin Dashboard
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link" href="admin_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link active dropdown-toggle" href="#" id="approvalDropdown" role="button" data-toggle="dropdown">Approval</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="USER_req.jsp">Donor Approval</a>
                                <a class="dropdown-item" href="hotel_req.jsp">Hotel Approval</a>
                            <a class="dropdown-item" href="ORPHANAGE_req.jsp">Orphanage Approvals</a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="requestDropdown" role="button" data-toggle="dropdown">Orphan Requests</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_req.jsp">Orphan Req Donor Food</a>
                            <a class="dropdown-item" href="View_Clothes_Req.jsp">Orphan Req Clothes</a>
                            <a class="dropdown-item" href="viewhotel_req.jsp">Orphan Req Hotel Food</a>
                            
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
               <div class="table-responsive">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Profile Picture</th>
                    <th>User Name</th>
                    <th>Email</th>
                    <th>Mobile No</th>
                    <th>Address</th>
                  
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
               <%
                   DbConnection db1=new  DbConnection();
                   String query="select * from hotel_reg where sts='NO'";
                   ResultSet rs=db1.Select(query);
                   while(rs.next())
                   {
               %>

        <tr>
            <td><img src="servlet_9.jsp?name=<%=rs.getInt("ID")%> " style="width: 250px; height: 180px;"></td> 
            <td><%=rs.getString("hname")%></td>
            <td><%=rs.getString("Mailid")%></td>
            <td><%=rs.getString("num")%></td>
            <td><%=rs.getString("add")%></td>
            
            <td><%=rs.getString("sts")%></td>
            <td>
    <button class="btn btn-info btn-view-doc"
            data-id="<%= rs.getInt("ID") %>">
        View Document
    </button>

    <a href="request9.jsp?hname=<%= rs.getInt("ID") %>"
       class="btn btn-success"
       id="approve_<%= rs.getInt("ID") %>"
       style="display:none;">
       Approve
    </a>

    <a href="request8.jsp?hname=<%= rs.getInt("ID") %>"
       class="btn btn-danger"
       id="reject_<%= rs.getInt("ID") %>"
       style="display:none;">
       Reject
    </a>
</td>

        </tr>
           <%
                   }
           %>
       </table>
            
     </div>
       
<div class="modal fade" id="docModal" tabindex="-1" role="dialog" aria-labelledby="docModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="docModalLabel">Document Details</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body" id="docContent">
        <!-- AJAX response will load here -->
      </div>
    </div>
  </div>
</div>
   
<!-- JavaScript Libraries -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script> <!-- Full version for AJAX -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<script>
$(document).ready(function () {

    let selectedId = null;

    $(document).on("click", ".btn-view-doc", function () {
        selectedId = $(this).data("id");

        $.ajax({
            url: "hotel_doc.jsp",
            method: "GET",
            data: { id: selectedId },
            success: function (response) {
                $("#docContent").html(response);
                $("#docModal").modal("show");
            },
            error: function () {
                alert("Unable to load the document.");
            }
        });
    });

    $("#docModal").on("hidden.bs.modal", function () {
        if (selectedId !== null) {
            $("#sts_" + selectedId).text("VIEWED");
            $("#approve_" + selectedId).show();
            $("#reject_" + selectedId).show();
            selectedId = null;
        }
    });

});
</script>

</body>
</html>