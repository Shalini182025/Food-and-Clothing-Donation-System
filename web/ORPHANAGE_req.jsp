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
        .navbar-brand img {
            height: 50px;
        }
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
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
       .table td, .table th {
    vertical-align: middle !important;
}

.btn-sm {
    min-width: 90px;
    margin: 6px;
}

.card {
    border-radius: 10px;
}

.badge-warning {
    font-size: 14px;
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
               <div class="container mt-4">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white text-center">
            <h4>Orphanage Approval Requests</h4>
        </div>

        <div class="card-body table-responsive">

            <table class="table table-hover table-bordered text-center align-middle">
                <thead class="thead-dark">
                    <tr>
                        <th>Profile</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Mobile</th>
                        <th>Address</th>
                        <th>Status</th>
                        <th width="250">Action</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    DbConnection db1 = new DbConnection();
                    String query = "select * from orphanage_reg where sts='NO'";
                    ResultSet rs = db1.Select(query);

                    while (rs.next()) {
                %>

                    <tr>
                        <td>
                            <img src="servlet_7.jsp?name=<%=rs.getInt("s_no")%>"
                                 class="img-thumbnail"
                                 style="width:120px;height:120px;object-fit:cover;">
                        </td>

                        <td class="font-weight-bold">
                            <%=rs.getString("fname")%>
                        </td>

                        <td><%=rs.getString("Mailid")%></td>
                        <td><%=rs.getString("num")%></td>

                        <td style="max-width:250px; word-wrap:break-word;">
                            <%=rs.getString("add")%>
                        </td>

                        <td id="sts_<%= rs.getInt("s_no") %>">
                            <span class="badge badge-warning p-2">
                                <%=rs.getString("sts")%>
                            </span>
                        </td>

                        <td>
                            <div class="d-flex justify-content-center gap-2 flex-wrap">

                                <button class="btn btn-info btn-sm mb-1 btn-view-doc"
                                        data-userid="<%= rs.getInt("s_no") %>">
                                    <i class="fas fa-file-alt"></i> View
                                </button>

                                <a href="request2.jsp?fname=<%= rs.getInt("s_no") %>"
                                   class="btn btn-success btn-sm mb-1"
                                   id="approve_<%= rs.getInt("s_no") %>"
                                   style="display:none;">
                                   <i class="fas fa-check"></i> Approve
                                </a>

                                <a href="request5.jsp?fname=<%= rs.getInt("s_no") %>"
                                   class="btn btn-danger btn-sm mb-1"
                                   id="reject_<%= rs.getInt("s_no") %>"
                                   style="display:none;">
                                   <i class="fas fa-times"></i> Reject
                                </a>

                            </div>
                        </td>
                    </tr>

                <%
                    }
                %>

                </tbody>
            </table>

        </div>
    </div>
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

    // Open modal and load document
    $(document).on("click", ".btn-view-doc", function () {

        let userId = $(this).data("userid");

        // Store userId in modal
        $("#docModal").data("userid", userId);

        $.ajax({
            url: "orphanage_doc.jsp",
            method: "GET",
            data: { id: userId },
            success: function (response) {
                $("#docContent").html(response);
                $("#docModal").modal("show");
            },
            error: function () {
                alert("Unable to load the document.");
            }
        });
    });

    // When modal closes
    $("#docModal").on("hidden.bs.modal", function () {

        let userId = $(this).data("userid");

        if (userId) {
            $("#sts_" + userId).text("VIEWED");
            $("#approve_" + userId).show();
            $("#reject_" + userId).show();
        }
    });
});
</script>
</body>
</html>
