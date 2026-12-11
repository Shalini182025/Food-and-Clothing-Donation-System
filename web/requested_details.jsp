<%@page import="Connection.DbConnection"%>
<%@page import="java.net.InetAddress"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.google.zxing.*" %>
<%@ page import="com.google.zxing.client.j2se.MatrixToImageWriter" %>
<%@ page import="com.google.zxing.common.BitMatrix" %>
<%@ page import="com.google.zxing.BarcodeFormat" %>
<%@ page import="java.nio.file.Paths" %>
<!DOCTYPE html>
<html>
<head>
   <%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - User Registration</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    
    <style>
        /* ===== NAVBAR STYLES (UNCHANGED) ===== */
        body {
            background-color: #f0f3f4;
            color: #333;
            font-family: 'Arial', sans-serif;
        }
        .navbar {
            background-color: #333;
        }
        .navbar-nav .nav-item {
            margin: 0 15px;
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

        /* ===== ADVANCED STYLES BELOW NAVBAR ===== */

        /* Page Body */
        body {
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            min-height: 100vh;
            font-family: 'DM Sans', sans-serif;
            color: #e0e0e0;
        }

        /* Animated background particles effect */
        body::before {
            content: '';
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: 
                radial-gradient(ellipse at 20% 50%, rgba(120, 80, 255, 0.15) 0%, transparent 50%),
                radial-gradient(ellipse at 80% 20%, rgba(255, 120, 80, 0.1) 0%, transparent 40%),
                radial-gradient(ellipse at 60% 80%, rgba(80, 200, 255, 0.1) 0%, transparent 40%);
            pointer-events: none;
            z-index: 0;
        }

        /* Main content wrapper */
        .content-wrapper {
            position: relative;
            z-index: 1;
            padding: 40px 20px 80px;
        }

        /* Section Headings */
        .section-heading {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            text-align: center;
            margin: 50px 0 30px;
            position: relative;
            color: #fff;
            letter-spacing: 1px;
        }
        .section-heading::before {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: linear-gradient(90deg, #f0c14b, #ff6b6b);
            margin: 0 auto 14px;
            border-radius: 2px;
        }
        .section-heading::after {
            content: '';
            display: block;
            width: 30px;
            height: 4px;
            background: linear-gradient(90deg, #6be5ff, #7b5ea7);
            margin: 8px auto 0;
            border-radius: 2px;
        }

        /* Cards Grid */
        .cards-grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 28px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Request Card */
        .request-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.12);
            border-radius: 20px;
            padding: 28px;
            width: 360px;
            box-shadow: 
                0 8px 32px rgba(0, 0, 0, 0.4),
                inset 0 1px 0 rgba(255,255,255,0.1);
            transition: transform 0.35s cubic-bezier(0.23, 1, 0.32, 1), 
                        box-shadow 0.35s cubic-bezier(0.23, 1, 0.32, 1),
                        border-color 0.35s ease;
            position: relative;
            overflow: hidden;
            animation: cardFadeIn 0.6s ease both;
        }
        .request-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 3px;
            background: linear-gradient(90deg, #f0c14b, #ff6b6b, #6be5ff);
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        .request-card:hover {
            transform: translateY(-10px) scale(1.01);
            box-shadow: 
                0 20px 60px rgba(0, 0, 0, 0.5),
                0 0 0 1px rgba(240, 193, 75, 0.3),
                inset 0 1px 0 rgba(255,255,255,0.15);
            border-color: rgba(240, 193, 75, 0.35);
        }
        .request-card:hover::before {
            opacity: 1;
        }

        @keyframes cardFadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Card Header */
        .request-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 1.1rem;
            font-weight: 600;
            color: #f0c14b;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 12px;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .request-card h3::before {
            content: '#';
            color: rgba(240, 193, 75, 0.5);
            font-size: 0.9em;
        }

        /* Card Info Rows */
        .request-card p {
            margin: 10px 0;
            font-size: 0.92rem;
            color: rgba(255,255,255,0.75);
            display: flex;
            align-items: flex-start;
            gap: 8px;
            line-height: 1.5;
        }

        .label {
            font-weight: 600;
            color: rgba(255, 255, 255, 0.95);
            white-space: nowrap;
            min-width: 90px;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Status Badges */
        .status {
            padding: 4px 14px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.8rem;
            letter-spacing: 0.5px;
            display: inline-block;
            text-transform: uppercase;
        }
        .status.pending {
            background: rgba(255, 80, 80, 0.15);
            color: #ff8a8a;
            border: 1px solid rgba(255, 80, 80, 0.3);
        }
        .status.delivered {
            background: rgba(80, 220, 140, 0.15);
            color: #5ddc8e;
            border: 1px solid rgba(80, 220, 140, 0.3);
        }
        .status.allocated {
            background: rgba(80, 160, 255, 0.15);
            color: #5ab0ff;
            border: 1px solid rgba(80, 160, 255, 0.3);
        }

        /* Allocation Status Inline */
        span[style*="color: blue"] {
            color: #5ab0ff !important;
            font-weight: 600;
            background: rgba(80, 160, 255, 0.1);
            padding: 2px 10px;
            border-radius: 50px;
            border: 1px solid rgba(80, 160, 255, 0.25);
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        span[style*="color: gray"] {
            color: #aaa !important;
            background: rgba(180, 180, 180, 0.08);
            padding: 2px 10px;
            border-radius: 50px;
            border: 1px solid rgba(180,180,180,0.2);
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        span[style*="color: red"] {
            color: #ff8a8a !important;
            background: rgba(255, 80, 80, 0.1);
            padding: 2px 10px;
            border-radius: 50px;
            border: 1px solid rgba(255, 80, 80, 0.25);
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }

        /* QR Code Image */
        .request-card img {
            display: block;
            margin: 20px auto 16px;
            border-radius: 12px;
            border: 2px solid rgba(240, 193, 75, 0.3);
            box-shadow: 0 4px 20px rgba(240, 193, 75, 0.15), 0 0 0 6px rgba(240, 193, 75, 0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            background: #fff;
            padding: 6px;
        }
        .request-card img:hover {
            transform: scale(1.06);
            box-shadow: 0 8px 30px rgba(240, 193, 75, 0.35), 0 0 0 8px rgba(240, 193, 75, 0.08);
        }

        /* Track Button */
        .btn-primary.track-btn {
            display: block;
            width: 100%;
            text-align: center;
            margin-top: 16px;
            padding: 11px 20px;
            background: linear-gradient(135deg, #f0c14b, #e68a00);
            color: #1a1a2e;
            font-weight: 700;
            font-size: 0.88rem;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            border: none;
            border-radius: 10px;
            transition: all 0.3s cubic-bezier(0.23, 1, 0.32, 1);
            box-shadow: 0 4px 15px rgba(240, 193, 75, 0.3);
            text-decoration: none;
        }
        .btn-primary.track-btn:hover {
            background: linear-gradient(135deg, #ffe270, #f0c14b);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(240, 193, 75, 0.5);
            color: #1a1a2e;
            text-decoration: none;
        }

        /* Delivered Badge */
        .badge-warning.track-btn {
            display: block;
            width: 100%;
            text-align: center;
            margin-top: 16px;
            padding: 11px 20px;
            background: linear-gradient(135deg, rgba(80, 220, 140, 0.2), rgba(80, 220, 140, 0.1));
            color: #5ddc8e;
            font-weight: 700;
            font-size: 0.88rem;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            border: 1px solid rgba(80, 220, 140, 0.35);
            border-radius: 10px;
        }

        /* Section Divider */
        .section-divider {
            width: 100%;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent);
            margin: 20px 0;
        }

        /* Error paragraph */
        p[style*="color:red"] {
            background: rgba(255, 80, 80, 0.1);
            border: 1px solid rgba(255, 80, 80, 0.3);
            color: #ff8a8a !important;
            padding: 12px 20px;
            border-radius: 8px;
            text-align: center;
            max-width: 600px;
            margin: 20px auto;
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
            z-index: 100;
        }

        /* Scrollbar */
        ::-webkit-scrollbar {
            width: 6px;
        }
        ::-webkit-scrollbar-track {
            background: rgba(255,255,255,0.03);
        }
        ::-webkit-scrollbar-thumb {
            background: rgba(240, 193, 75, 0.4);
            border-radius: 3px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: rgba(240, 193, 75, 0.7);
        }
    </style>
</head>
<body>
    <%
    Integer userId = (Integer) session.getAttribute("U_Id");
    String mail_id=(String)session.getAttribute("mail_id");
    if(userId!= null){
        try
        {
            DbConnection db=new DbConnection();
            ResultSet rs=db.Select("select * from  orphanage_reg where Mailid='"+mail_id+"'");
            if(rs.next())
            {
                String mail_id1=rs.getString("Mailid");
    %>

    <!-- ===== NAVBAR (UNCHANGED) ===== -->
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
                    
                    <li class="nav-item "><a class="nav-link active" href="requested_details.jsp">QR</a></li>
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

    <!-- ===== MAIN CONTENT AREA ===== -->
    <div class="content-wrapper">

        <%
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DbConnection.openConnection();

            Statement stmt = con.createStatement();
            String pc_ip = InetAddress.getLocalHost().getHostAddress();

            // --- 1. User Clothes Requests ---
        %>

        <h2 class="section-heading">Cloth Requests QR</h2>
        <div class="cards-grid">

        <%
           ResultSet rs1 = stmt.executeQuery("SELECT * FROM user_req_clothes WHERE Orph_Mailid='"+mail_id1+"'");
            while(rs1.next()) {
                String reqId = "CLOTH-" + rs1.getInt("URC");
                int req =  rs1.getInt("URC");
                String donor_name = rs1.getString("D_Name");
                String orphan_name = rs1.getString("Orph_Name");
                String item = rs1.getString("Clothe_Type") + " (" + rs1.getString("Gender") + ")";
                String allocation_status = rs1.getString("sts");
                String delivery_status = rs1.getString("delivery_status");
                String statusClass = "pending";
                if("Delivered".equalsIgnoreCase(delivery_status)) statusClass = "delivered";
                else if("Allocated".equalsIgnoreCase(delivery_status)) statusClass = "allocated";
                String qrText = "http://"+pc_ip+":8084/food_wastage/ShownQrcode?reqId="+reqId+"&source=CLOTH";
                BitMatrix matrix = new MultiFormatWriter().encode(qrText, BarcodeFormat.QR_CODE, 150, 150);
                String qrFile = application.getRealPath("/")+"qr_"+reqId+".png";
                MatrixToImageWriter.writeToPath(matrix, "PNG", Paths.get(qrFile));
        %>

        <div class="request-card">
            <h3>Request ID: <%= reqId %></h3>
            <p><span class="label">Donor</span> <%= donor_name %></p>
            <p><span class="label">Orphanage</span> <%= orphan_name %></p>
            <p><span class="label">Item</span> <%= item %></p>
            <p><span class="label">Allocation</span>
                <% if ("YES".equalsIgnoreCase(allocation_status)) { %>
                    <span style="color: blue; font-weight: bold;">Allocated</span>
                <% } else { %>
                    <span style="color: gray; font-weight: bold;">Not Allocated</span>
                <% } %>
            </p>
            <p><span class="label">Status</span>
                <span class="status <%= statusClass %>"><%= delivery_status %></span>
            </p>
            <img src="qr_<%= reqId %>.png" alt="QR Code">
            <% if ("NO".equalsIgnoreCase(delivery_status) && ("YES".equalsIgnoreCase(allocation_status))){ %>
                <a href="trackDelivery_clothes.jsp?reqId=<%= req %>" class="btn btn-primary track-btn">
                    <i class="fas fa-map-marker-alt"></i> Track Delivery
                </a>
            <%} else if ("NO".equalsIgnoreCase(allocation_status)) { %>
                <span style="color: red; font-weight: bold;">Not Allocated</span>
            <% } else { %>
                <span class="badge badge-warning track-btn">
                    <i class="fas fa-check-circle"></i> Delivered
                </span>
            <% } %>
        </div>

        <%
            }
            rs1.close();
        %>
        </div><!-- /cards-grid -->

        <div class="section-divider"></div>

        <h2 class="section-heading">User Food Requests QR</h2>
        <div class="cards-grid">

        <%
            // --- 2. User Food Requests ---
            ResultSet rs2 = stmt.executeQuery("SELECT * FROM user_reqorphnage where Mailid='"+mail_id1+"'");
            while(rs2.next()) {
                String reqId = "FOOD-" + rs2.getInt("SID");
                int req1=rs2.getInt("SID");
                String donor_name = rs2.getString("f_name");
                String orphan_name=rs2.getString("fname");
                String item = rs2.getString("fitem");
                String status = rs2.getString("delivery_status");
                String sts=rs2.getString("sts");
                String statusClass = "pending";
                if("Delivered".equalsIgnoreCase(status)) statusClass = "delivered";
                else if("Allocated".equalsIgnoreCase(status)) statusClass = "allocated";
                String qrText = "http://"+pc_ip+":8084/food_wastage/ShownQrcode?reqId="+reqId+"&source=FOOD";
                BitMatrix matrix = new MultiFormatWriter().encode(qrText, BarcodeFormat.QR_CODE, 150, 150);
                String qrFile = application.getRealPath("/")+"qr_"+reqId+".png";
                MatrixToImageWriter.writeToPath(matrix, "PNG", Paths.get(qrFile));
        %>

        <div class="request-card">
            <h3>Request ID: <%= reqId %></h3>
            <p><span class="label">Donor</span> <%= donor_name %></p>
            <p><span class="label">Orphan</span> <%= orphan_name %></p>
            <p><span class="label">Item</span> <%= item %></p>
            <p><span class="label">Allocation</span>
                <% if ("YES".equalsIgnoreCase(sts)) { %>
                    <span style="color: blue; font-weight: bold;">Allocated</span>
                <% } else { %>
                    <span style="color: gray; font-weight: bold;">Not Allocated</span>
                <% } %>
            </p>
            <p><span class="label">Status</span>
                <span class="status <%= statusClass %>"><%= status %></span>
            </p>
            <img src="qr_<%= reqId %>.png" alt="QR Code">
            <% if ("NO".equalsIgnoreCase(status) && ("YES".equalsIgnoreCase(sts))){ %>
                <a href="trackDelivery_userfood.jsp?reqId=<%= req1 %>" class="btn btn-primary track-btn">
                    <i class="fas fa-map-marker-alt"></i> Track Delivery
                </a>
            <%} else if ("NO".equalsIgnoreCase(sts)) { %>
                <span style="color: red; font-weight: bold;">Not Allocated</span>
            <% } else { %>
                <span class="badge badge-warning track-btn">
                    <i class="fas fa-check-circle"></i> Delivered
                </span>
            <% } %>
        </div>

        <%
            }
            rs2.close();
        %>
        </div><!-- /cards-grid -->

        <div class="section-divider"></div>

        <h2 class="section-heading">Hotel Food Requests QR</h2>
        <div class="cards-grid">

        <%
            // --- 3. Hotel Food Requests ---
            ResultSet rs3 = stmt.executeQuery("SELECT * FROM hotel_reqorphnage where Mailid='"+mail_id1+"'");
            while(rs3.next()) {
                String reqId = "HOTEL-" + rs3.getInt("UID");
                int req3=rs3.getInt("UID");
                String hotel_name = rs3.getString("h_name");
                String orphan_name=rs3.getString("fname");
                String item = rs3.getString("fitem");
                String status = rs3.getString("delivery_status");
                String sts=rs3.getString("sts");
                String statusClass = "pending";
                if("Delivered".equalsIgnoreCase(status)) statusClass = "delivered";
                else if("Allocated".equalsIgnoreCase(status)) statusClass = "allocated";
                String qrText = "http://"+pc_ip+":8084/food_wastage/ShownQrcode?reqId="+reqId+"&source=HOTEL";
                BitMatrix matrix = new MultiFormatWriter().encode(qrText, BarcodeFormat.QR_CODE, 150, 150);
                String qrFile = application.getRealPath("/")+"qr_"+reqId+".png";
                MatrixToImageWriter.writeToPath(matrix, "PNG", Paths.get(qrFile));
        %>

        <div class="request-card">
            <h3>Request ID: <%= reqId %></h3>
            <p><span class="label">Hotel</span> <%= hotel_name %></p>
            <p><span class="label">Orphan</span> <%= orphan_name %></p>
            <p><span class="label">Item</span> <%= item %></p>
            <p><span class="label">Allocation</span>
                <% if ("YES".equalsIgnoreCase(sts)) { %>
                    <span style="color: blue; font-weight: bold;">Allocated</span>
                <% } else { %>
                    <span style="color: gray; font-weight: bold;">Not Allocated</span>
                <% } %>
            </p>
            <p><span class="label">Status</span>
                <span class="status <%= statusClass %>"><%= status %></span>
            </p>
            <img src="qr_<%= reqId %>.png" alt="QR Code">
            <% if ("NO".equalsIgnoreCase(status) && ("YES".equalsIgnoreCase(sts))){ %>
                <a href="trackDeliver_hotelfood.jsp?reqId=<%= req3 %>" class="btn btn-primary track-btn">
                    <i class="fas fa-map-marker-alt"></i> Track Delivery
                </a>
            <%} else if ("NO".equalsIgnoreCase(sts)) { %>
                <span style="color: red; font-weight: bold;">Not Allocated</span>
            <% } else { %>
                <span class="badge badge-warning track-btn">
                    <i class="fas fa-check-circle"></i> Delivered
                </span>
            <% } %>
        </div>

        <%
            }
            rs3.close();
            stmt.close();
            con.close();

        } catch(Exception e){ 
            e.printStackTrace(); 
            out.println("<p style='color:red;'>Error: "+e.getMessage()+"</p>");
        }
        %>

        </div><!-- /cards-grid -->

    </div><!-- /content-wrapper -->

    <%
        }
      
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    } else {
        session.setAttribute("msg", "Session Out Please Login");
        response.sendRedirect("error.jsp");
    }
    %>

    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script>
        // Staggered card animation on load
        document.querySelectorAll('.request-card').forEach((card, i) => {
            card.style.animationDelay = (i * 0.08) + 's';
        });
    </script>
</body>
</html>
