<%@page import="java.sql.*"%>
<%@page import="Connection.DbConnection"%>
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
   </head>
    <body id="top">
         <%
             Integer id = (Integer) session.getAttribute("U_Id");
             String name = (String) session.getAttribute("mail_id");

            if (id != null && name != null) {
                try {
                    DbConnection db = new DbConnection();
                    ResultSet userResult = db.Select("SELECT * FROM orphanage_reg  WHERE s_no='" + id + "' AND Mailid='" + name + "'");
                    if (userResult.next()) {
                        String userName = userResult.getString("fname");
                        String lat = userResult.getString("lat");
                        String lon = userResult.getString("lan");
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
                    <li class="nav-item "><a class="nav-link " href="view_orphanage_reqs.jsp">View Req</a></li>
                        <li class="nav-item "><a class="nav-link active" href="orphan_query.jsp">Query</a></li> 
                         <li class="nav-item">
                        <a class="nav-link" href="index.jsp">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>




        <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {%>

        <script>
            var ss = '<%=msg%>';
            alert(ss);
        </script>

        <%
                session.removeAttribute("msg");
            }
        %>
        
        <div class="container py-5">
            <h2 class="mb-4 text-center text-primary">Orphan Query System</h2>

            <%
                // Separate connections to avoid ResultSet closed issue
                DbConnection db1 = new DbConnection();
                DbConnection db2 = new DbConnection();

                // Fetch doctors
                ResultSet doctors = db1.Select("SELECT ID,dname FROM add_deliveryperson");

                // Fetch current user
                ResultSet rs1 = db2.Select("SELECT * FROM  orphanage_reg LIMIT 1");
                String Username = "";
                String mail_id = "";
                if (rs1.next()) {
                    Username = rs1.getString("fname");
                    mail_id = rs1.getString("Mailid");
                }
            %>

            <!-- Query Form Card -->
            <div class="card shadow-sm mb-5">
                <div class="card-header bg-primary text-white">Send Message to Volunteer</div>
                <div class="card-body">
                    <form action="orphan_query" method="post" class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Orphan Name</label>
                            <input type="text" name="p_name" value="<%=Username%>" class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Orphan Email</label>
                            <input type="email" name="mail" value="<%=mail_id%>" class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Select Volunteer</label>
                            <select name="doctor_id" class="form-select" required>
                                <%
                                    while (doctors.next()) {
                                %>
                                <option value="<%=doctors.getInt("ID")%>">
                                    <%=doctors.getString("dname")%>
                                </option>
                                <%
                                    }
                                %>
                            </select>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Enter Your Query</label>
                            <textarea name="query" rows="5" class="form-control" required></textarea>
                        </div>

                        <div class="col-12 text-end">
                            <button type="submit" class="btn btn-success">Send Request</button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- My Queries Table -->
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">My Queries</div>
                <div class="card-body">
                    <table class="table table-bordered table-hover align-middle text-center">
                        <thead class="table-dark">
                            <tr>
                                <th>Orphan Name</th>
                                <th>Orphan Email</th>
                                <th>Volunteer</th>
                                <th>Message</th>
                                <th>Status</th>
                                <th>Answer</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                DbConnection db3 = new DbConnection();
                                ResultSet queries = db3.Select(
                                        "SELECT r.*, d.dname FROM rply r "
                                        + "JOIN add_deliveryperson d ON r.delivery_id = d.ID "
                                        + "ORDER BY r.id DESC"
                                );
                                while (queries.next()) {
                                    String status = queries.getString("status");
                                    String badgeClass = "secondary";
                                    if ("Waiting".equalsIgnoreCase(status)) {
                                        badgeClass = "warning";
                                    } else if ("Answered".equalsIgnoreCase(status)) {
                                        badgeClass = "success";
                                    }
                            %>
                            <tr>
                                <td><%=queries.getString("orphan_name")%></td>
                                <td><%=queries.getString("orphan_mail")%></td>
                                <td><%=queries.getString("dname")%></td>
                                <td class="text-start"><%=queries.getString("query")%></td>
                                <td><span class="badge bg-<%=badgeClass%>"><%=status%></span></td>
                                <td><%=queries.getString("ans") != null && !queries.getString("ans").isEmpty() ? queries.getString("ans") : "Waiting"%></td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                        <%
                        }
                    } catch (Exception e) {
                        out.println("Error: " + e.getMessage());
                    }
                } else {
                    session.setAttribute("msg", "Session Out Please Login");
                    
                }
            %>

                </div>
            </div>
        </div>
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
