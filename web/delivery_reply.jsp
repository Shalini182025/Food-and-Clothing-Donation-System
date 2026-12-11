<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - User Registration</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
        body {
            background-color: #f7f7f7;
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
        }

      .navbar {
            background-color: #333;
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
        
        /* Registration Table */
        .registration-form {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 40px;
        }

        .registration-form h3 {
            color: #2c3e50;
            font-weight: bold;
            margin-bottom: 20px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #34495e;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        
        /* Footer Styling */
        .footer {
            background-color: #34495e;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            bottom: 0;
            width: 100%;
        }

        /* Responsive design for small devices */
        @media (max-width: 768px) {
            .hero-section {
                padding: 40px 20px;
            }
            .cta-button {
                font-size: 1.1em;
                padding: 10px 25px;
            }
        }
        .navbar-nav {
    margin-left: auto;
}

.navbar-nav .nav-item {
    margin-right: 10px; /* Adjust the spacing */
}

.navbar-nav .nav-item:last-child {
    margin-right: 0; /* Removes space after the last item */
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
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Food Waste Mgmt
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav d-flex align-items-center">

                
                    <li class="nav-item active"><a class="nav-link" href="delivery_home.jsp">Home</a></li>
                       <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Assigned Deliveries</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_allocatefood.jsp">Donor Food Allocated</a>
                            <a class="dropdown-item" href="viewuser_allocatecloth.jsp">Donor Cloth Allocated</a>
                            <a class="dropdown-item" href="viewhotel_allocatefood.jsp">Hotel Food ALLOCATED</a>
                        </div>
                        <li class="nav-item"><a class="nav-link active" href="delivery_reply.jsp">Orphan Queries</a></li>
                    </li>                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

<br><br><br><br><br><br>

<div class="container">
    <div class="card p-4">
        <h2 class="mb-3">Orphan Queries</h2>

        <%
            
            Integer delivery_id = (Integer) session.getAttribute("U_Id");

            if(delivery_id != null){
                try{
                    DbConnection db = new DbConnection();

                    // Check if delivery person exists
                    ResultSet rs4 = db.Select("SELECT * FROM add_deliveryperson WHERE ID=" + delivery_id);
                    if(rs4.next()){
                        
                    int delivery_id1=rs4.getInt("ID");
                        // Display queries assigned to this volunteer
        %>
        <div class="table-responsive">
            <table class="table table-hover table-bordered align-middle">
                <thead class="table-primary">
                    <tr>
                        <th>Orphan Name</th>
                        <th>Orphan Email</th>
                        <th>Query</th>
                        <th>Status</th>
                        <th>Answer</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        ResultSet rs = db.Select("SELECT * FROM rply WHERE delivery_id=" + delivery_id1 + " ORDER BY id DESC");
                        while(rs.next()){
                    %>
                    <tr>
                        <td><%= rs.getString("orphan_name") %></td>
                        <td><%= rs.getString("orphan_mail") %></td>
                        <td><%= rs.getString("query") %></td>
                        <td>
                            <span class="badge <%= rs.getString("status").equalsIgnoreCase("Pending") ? "bg-warning text-dark" : "bg-success" %>">
                                <%= rs.getString("status") %>
                            </span>
                        </td>
                        <td><%= rs.getString("ans") != null ? rs.getString("ans") : "<span class='text-muted'>Waiting</span>" %></td>
                        <td>
                            <form action="delivery_reply" method="post" class="d-flex gap-2">
                                <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                                <input type="text" name="ans" class="form-control reply-input" placeholder="Reply here" required>
                                <button type="submit" class="btn btn-success btn-sm">Send</button>
                            </form>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
        <%
                    } else {
                        out.println("<p class='text-danger'>Delivery volunteer not found.</p>");
                    }
                } catch(Exception e){
                    out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
                }
            } else {
                out.println("<p class='text-danger'>Session expired. Please login again.</p>");
            }
        %>
    </div>
</div>
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
        <script>
            function displayAlert() {
                alert("Welcome to Food Wastage Management for Delivery Personnel!");
            }
        </script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
