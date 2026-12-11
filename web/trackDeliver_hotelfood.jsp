<%@page import="Connection.DbConnection"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Live Delivery Tracking</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700&family=Nunito:wght@400;600;700;800&display=swap" rel="stylesheet">
    <!-- Leaflet -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    <link rel="stylesheet" href="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.css" />

    <style>
        /* ===== NAVBAR STYLES (UNCHANGED) ===== */
        .navbar { background: rgba(0,0,0,0.6); padding: 15px 30px; transition: all 0.3s ease-in-out; }
        .navbar-brand img { height: 50px; }
        .navbar-nav .nav-item { margin: 0 20px; }
        .navbar-nav .nav-link { font-size: 18px; color: #fff; transition: 0.3s; }
        .navbar-nav .nav-item .nav-link:hover { color: #f0c14b; }
        .navbar-nav .nav-item .nav-link.active { background-color: #f0c14b; color: white; font-weight: bold; border-radius: 5px; padding: 10px 15px; }
        a { color: white; }
        .active { background-color: #f0c14b !important; color: #333 !important; }
        .navbar-dark .navbar-nav .nav-link { color: rgb(249, 239, 239); }

        /* ===== GLOBAL ===== */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #1a1a6e 0%, #2d6a9f 25%, #11998e 50%, #38ef7d 75%, #f7971e 100%);
            background-size: 400% 400%;
            animation: bgShift 12s ease infinite;
            color: #fff;
            overflow-x: hidden;
        }
        @keyframes bgShift {
            0%   { background-position: 0% 50%; }
            50%  { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Mesh overlay for depth */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse at 20% 20%, rgba(255,255,255,0.08) 0%, transparent 55%),
                radial-gradient(ellipse at 80% 80%, rgba(255,200,0,0.1) 0%, transparent 50%),
                radial-gradient(ellipse at 60% 10%, rgba(56,239,125,0.08) 0%, transparent 40%);
            pointer-events: none;
            z-index: 0;
        }

        /* Floating shapes */
        .bubble {
            position: fixed;
            border-radius: 50%;
            opacity: 0.12;
            pointer-events: none;
            z-index: 0;
            animation: floatBubble linear infinite;
        }
        .bubble:nth-child(1) { width:220px; height:220px; background:#38ef7d; top:-60px; left:-60px; animation-duration:18s; }
        .bubble:nth-child(2) { width:160px; height:160px; background:#f7971e; bottom:80px; right:-40px; animation-duration:14s; animation-delay:-6s; }
        .bubble:nth-child(3) { width:100px; height:100px; background:#a18cd1; top:40%; left:85%; animation-duration:20s; animation-delay:-3s; }
        .bubble:nth-child(4) { width:80px;  height:80px;  background:#f0c14b; top:70%; left:5%;  animation-duration:16s; animation-delay:-9s; }
        @keyframes floatBubble {
            0%   { transform: translateY(0) scale(1); }
            50%  { transform: translateY(-40px) scale(1.08); }
            100% { transform: translateY(0) scale(1); }
        }

        .page-wrapper {
            position: relative;
            z-index: 1;
            padding: 28px 20px 80px;
            max-width: 1120px;
            margin: 0 auto;
        }

        /* ===== PAGE HEADER ===== */
        .page-header {
            text-align: center;
            padding: 24px 0 18px;
        }
        .badge-live {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255,255,255,0.18);
            border: 1.5px solid rgba(255,255,255,0.4);
            color: #fff;
            font-size: 0.73rem;
            font-weight: 800;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            padding: 6px 18px;
            border-radius: 50px;
            margin-bottom: 14px;
            backdrop-filter: blur(8px);
        }
        .pulse-dot {
            width: 9px; height: 9px;
            background: #ff4444;
            border-radius: 50%;
            animation: pulseDot 1.2s ease-in-out infinite;
            box-shadow: 0 0 8px #ff4444;
        }
        @keyframes pulseDot {
            0%, 100% { box-shadow: 0 0 0 0 rgba(255,68,68,0.7); }
            50%       { box-shadow: 0 0 0 9px rgba(255,68,68,0); }
        }
        .page-header h1 {
            font-family: 'Orbitron', monospace;
            font-size: clamp(1.5rem, 3.5vw, 2.4rem);
            font-weight: 700;
            color: #fff;
            letter-spacing: 4px;
            text-transform: uppercase;
            text-shadow: 0 4px 24px rgba(0,0,0,0.3);
            margin-bottom: 6px;
        }
        .page-header p {
            color: rgba(255,255,255,0.75);
            font-size: 0.95rem;
            letter-spacing: 0.5px;
        }

        /* ===== STATS STRIP ===== */
        .stats-strip {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
            margin: 22px 0;
        }
        @media (max-width: 768px) { .stats-strip { grid-template-columns: repeat(2, 1fr); } }

        .stat-card {
            background: rgba(255,255,255,0.18);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1.5px solid rgba(255,255,255,0.35);
            border-radius: 20px;
            padding: 20px 16px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            position: relative;
            overflow: hidden;
        }
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 4px;
            background: var(--bar-color, linear-gradient(90deg,#f0c14b,#ff9a00));
            border-radius: 20px 20px 0 0;
        }
        .stat-card:hover {
            transform: translateY(-6px) scale(1.03);
            box-shadow: 0 16px 40px rgba(0,0,0,0.25);
        }
        .stat-card .stat-icon { font-size: 1.6rem; margin-bottom: 6px; }
        .stat-card .stat-value {
            font-family: 'Orbitron', monospace;
            font-size: 1.45rem;
            font-weight: 700;
            color: #fff;
            text-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        .stat-card .stat-label {
            font-size: 0.7rem;
            color: rgba(255,255,255,0.7);
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-top: 4px;
        }

        /* ===== TRACKING PANEL ===== */
        .tracking-panel {
            display: grid;
            grid-template-columns: 310px 1fr;
            gap: 18px;
            align-items: start;
        }
        @media (max-width: 900px) { .tracking-panel { grid-template-columns: 1fr; } }

        /* ===== GLASS CARDS ===== */
        .glass-card {
            background: rgba(255,255,255,0.18);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            border: 1.5px solid rgba(255,255,255,0.35);
            border-radius: 22px;
            padding: 22px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.15);
            margin-bottom: 14px;
        }
        .card-title {
            font-size: 0.7rem;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.6);
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 700;
        }
        .card-title i { color: #f0c14b; }

        /* ETA */
        .eta-display { text-align: center; padding: 8px 0; }
        .eta-time {
            font-family: 'Orbitron', monospace;
            font-size: 3.2rem;
            font-weight: 700;
            color: #fff;
            text-shadow: 0 0 30px rgba(255,210,0,0.6), 0 4px 16px rgba(0,0,0,0.3);
            line-height: 1;
        }
        .eta-unit {
            font-size: 0.75rem;
            color: rgba(255,255,255,0.6);
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-top: 6px;
        }
        .eta-note {
            display: inline-block;
            margin-top: 12px;
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.3);
            border-radius: 50px;
            padding: 4px 16px;
            font-size: 0.78rem;
            color: rgba(255,255,255,0.85);
        }

        /* Route Progress */
        .route-progress { position: relative; padding-left: 30px; }
        .route-progress::before {
            content: '';
            position: absolute;
            left: 10px; top: 16px; bottom: 16px;
            width: 3px;
            background: linear-gradient(180deg, #f0c14b 0%, #38ef7d 100%);
            border-radius: 2px;
        }
        .route-stop { position: relative; margin-bottom: 26px; }
        .route-stop:last-child { margin-bottom: 0; }
        .route-stop .stop-dot {
            position: absolute;
            left: -26px; top: 4px;
            width: 16px; height: 16px;
            border-radius: 50%;
            border: 3px solid;
            background: rgba(255,255,255,0.9);
        }
        .route-stop.origin .stop-dot { border-color: #f0c14b; box-shadow: 0 0 14px rgba(240,193,75,0.8); }
        .route-stop.dest   .stop-dot { border-color: #38ef7d; box-shadow: 0 0 14px rgba(56,239,125,0.8); }
        .stop-type { font-size: 0.68rem; letter-spacing: 1.5px; text-transform: uppercase; color: rgba(255,255,255,0.5); margin-bottom: 3px; font-weight: 700; }
        .stop-name { font-size: 0.97rem; font-weight: 700; color: #fff; }

        /* Steps */
        .status-steps { display: flex; flex-direction: column; gap: 14px; }
        .step-item { display: flex; align-items: center; gap: 14px; }
        .step-icon {
            width: 42px; height: 42px;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 0.95rem; flex-shrink: 0;
            font-weight: 700;
        }
        .step-icon.done    { background: linear-gradient(135deg,#38ef7d,#11998e); color: #fff; box-shadow: 0 4px 14px rgba(56,239,125,0.5); }
        .step-icon.active  { background: linear-gradient(135deg,#f7971e,#ffd200); color: #fff; box-shadow: 0 4px 14px rgba(247,151,30,0.6); animation: stepPulse 2s ease-in-out infinite; }
        .step-icon.upcoming{ background: rgba(255,255,255,0.12); color: rgba(255,255,255,0.35); border: 1.5px solid rgba(255,255,255,0.2); }
        @keyframes stepPulse {
            0%,100% { box-shadow: 0 0 0 0 rgba(247,151,30,0.6); }
            50%      { box-shadow: 0 0 0 10px rgba(247,151,30,0); }
        }
        .step-label { font-size: 0.9rem; font-weight: 700; color: #fff; }
        .step-sublabel { font-size: 0.73rem; color: rgba(255,255,255,0.5); }

        /* Refresh bar */
        .refresh-bar { height: 5px; background: rgba(255,255,255,0.15); border-radius: 3px; overflow: hidden; margin-top: 8px; }
        .refresh-bar-fill { height: 100%; background: linear-gradient(90deg,#38ef7d,#f7971e,#f0c14b); border-radius: 3px; animation: refreshFill 10s linear infinite; }
        @keyframes refreshFill { 0%{width:0%} 100%{width:100%} }
        .refresh-note { text-align: right; font-size: 0.68rem; color: rgba(255,255,255,0.45); letter-spacing: 1px; margin-top: 6px; }

        /* ===== MAP CONTAINER ===== */
        .map-container {
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            border: 1.5px solid rgba(255,255,255,0.35);
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 12px 40px rgba(0,0,0,0.2);
        }
        .map-header {
            padding: 16px 22px;
            background: rgba(255,255,255,0.1);
            border-bottom: 1.5px solid rgba(255,255,255,0.2);
            display: flex; align-items: center; justify-content: space-between;
        }
        .map-title {
            font-family: 'Orbitron', monospace;
            font-size: 0.68rem;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.7);
            display: flex; align-items: center; gap: 8px;
        }
        .map-title i { color: #f0c14b; }
        .live-badge {
            display: flex; align-items: center; gap: 6px;
            font-size: 0.72rem; font-weight: 800;
            letter-spacing: 1.5px; color: #38ef7d;
            text-transform: uppercase;
        }
        .live-dot { width: 8px; height: 8px; background: #38ef7d; border-radius: 50%; animation: pulseDot 1.2s ease-in-out infinite; box-shadow: 0 0 8px #38ef7d; }
        #map { height: 510px; width: 100%; }

        /* Leaflet routing panel */
        .leaflet-routing-container {
            background: rgba(255,255,255,0.9) !important;
            border-radius: 12px !important;
            color: #333 !important;
            font-family: 'Nunito', sans-serif !important;
            font-size: 13px !important;
            max-width: 200px !important;
            box-shadow: 0 4px 20px rgba(0,0,0,0.2) !important;
        }

        /* Alert */
        .alert-custom {
            background: rgba(255,80,80,0.2);
            border: 1.5px solid rgba(255,80,80,0.5);
            color: #fff;
            border-radius: 14px;
            padding: 18px 24px;
            text-align: center;
            margin: 30px auto;
            max-width: 500px;
            backdrop-filter: blur(10px);
        }

        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.05); }
        ::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.3); border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: rgba(255,255,255,0.5); }

        .footer { background-color: #2c3e50; color: white; padding: 10px; text-align: center; position: fixed; bottom: 0; width: 100%; z-index: 100; }
    </style>
</head>
<body>

    <!-- Floating bubbles -->
    <div class="bubble"></div>
    <div class="bubble"></div>
    <div class="bubble"></div>
    <div class="bubble"></div>

    <!-- ===== NAVBAR (UNCHANGED) ===== -->
    <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#"></a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item"><a class="nav-link" href="Orphanage_home.jsp">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">View Items</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="viewuser_extrafood.jsp">Donor Food Details</a>
                            <a class="dropdown-item" href="view_extrafood.jsp">Hotel Food Details</a>
                            <a class="dropdown-item" href="view_clothes.jsp">Donor Cloth Details</a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="hotelDropdown" role="button" data-toggle="dropdown">Give Review</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="review_user.jsp">Donor Food Review</a>
                            <a class="dropdown-item" href="review_usercloth.jsp">Donor Cloth Review</a>
                            <a class="dropdown-item" href="review_hotel.jsp">Hotel Review</a>
                        </div>
                    </li>
                    <li class="nav-item"><a class="nav-link active" href="requested_details.jsp">QR</a></li>
                    <li class="nav-item"><a class="nav-link" href="orphan_request.jsp">My Request</a></li>
                    <li class="nav-item"><a class="nav-link" href="view_orphanage_reqs.jsp">Request details</a></li>
                    <li class="nav-item"><a class="nav-link" href="orphan_query.jsp">Queries</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ===== MAIN CONTENT ===== -->
    <div class="page-wrapper">

        <!-- Header -->
        <div class="page-header">
            <div class="badge-live"><div class="pulse-dot"></div> Live Tracking Active</div>
            <h1>📦 Delivery Tracker</h1>
            <p>Real-time delivery location &amp; estimated arrival time</p>
        </div>

        <%
            String reqId = request.getParameter("reqId");
            double orphanLat = 0, orphanLon = 0, deliveryLat = 0, deliveryLon = 0;
            String orphanName = "Orphanage", deliveryName = "Delivery Person";

            try {
                DbConnection db = new DbConnection();
                String sql = "SELECT fname, dname, orphan_lat, orphan_lan, delivery_lat, delivery_lan " +
                             "FROM allocate_deliveryhotel WHERE UID='" + reqId + "'";
                ResultSet rs = db.Select(sql);
                if (rs.next()) {
                    orphanLat    = rs.getDouble("orphan_lat");
                    orphanLon    = rs.getDouble("orphan_lan");
                    deliveryLat  = rs.getDouble("delivery_lat");
                    deliveryLon  = rs.getDouble("delivery_lan");
                    orphanName   = rs.getString("fname");
                    deliveryName = rs.getString("dname");
                } else {
        %>
                    <div class="alert-custom"><i class="fas fa-exclamation-triangle mr-2"></i> No tracking data found for this request.</div>
        <%
                }
            } catch (Exception e) {
                out.println("<div class='alert-custom'>Database Error: " + e.getMessage() + "</div>");
            }
        %>

        <!-- Stats Strip -->
        <div class="stats-strip">
            <div class="stat-card" style="--bar-color: linear-gradient(90deg,#f0c14b,#ff9a00);">
                <div class="stat-icon">⏱️</div>
                <div class="stat-value" id="statEta">--</div>
                <div class="stat-label">ETA (mins)</div>
            </div>
            <div class="stat-card" style="--bar-color: linear-gradient(90deg,#38ef7d,#11998e);">
                <div class="stat-icon">📍</div>
                <div class="stat-value" id="statDist">--</div>
                <div class="stat-label">Distance (km)</div>
            </div>
            <div class="stat-card" style="--bar-color: linear-gradient(90deg,#a18cd1,#fbc2eb);">
                <div class="stat-icon">🚚</div>
                <div class="stat-value" id="statStatus" style="font-size:1rem;">On Way</div>
                <div class="stat-label">Status</div>
            </div>
            <div class="stat-card" style="--bar-color: linear-gradient(90deg,#43e97b,#38f9d7);">
                <div class="stat-icon">🔄</div>
                <div class="stat-value" id="statRefresh">10s</div>
                <div class="stat-label">Next Refresh</div>
            </div>
        </div>

        <!-- Tracking Panel -->
        <div class="tracking-panel">

            <!-- LEFT Sidebar -->
            <div class="info-panel">

                <!-- ETA -->
                <div class="glass-card">
                    <div class="card-title"><i class="fas fa-clock"></i> Estimated Arrival</div>
                    <div class="eta-display">
                        <div class="eta-time" id="etaMinutes">--</div>
                        <div class="eta-unit">Minutes Away</div>
                        <div class="eta-note" id="etaArrivalTime">Calculating route...</div>
                    </div>
                </div>

                <!-- Route -->
                <div class="glass-card">
                    <div class="card-title"><i class="fas fa-route"></i> Route Info</div>
                    <div class="route-progress">
                        <div class="route-stop origin">
                            <div class="stop-dot"></div>
                            <div class="stop-type">🚚 Delivery Agent</div>
                            <div class="stop-name"><%= deliveryName %></div>
                        </div>
                        <div class="route-stop dest">
                            <div class="stop-dot"></div>
                            <div class="stop-type">🏠 Destination</div>
                            <div class="stop-name"><%= orphanName %></div>
                        </div>
                    </div>
                </div>

                <!-- Steps -->
                <div class="glass-card">
                    <div class="card-title"><i class="fas fa-tasks"></i> Delivery Progress</div>
                    <div class="status-steps">
                        <div class="step-item">
                            <div class="step-icon done"><i class="fas fa-check"></i></div>
                            <div class="step-text">
                                <div class="step-label">Order Confirmed</div>
                                <div class="step-sublabel">Request allocated</div>
                            </div>
                        </div>
                        <div class="step-item">
                            <div class="step-icon done"><i class="fas fa-check"></i></div>
                            <div class="step-text">
                                <div class="step-label">Pickup Done</div>
                                <div class="step-sublabel">Item collected</div>
                            </div>
                        </div>
                        <div class="step-item">
                            <div class="step-icon active"><i class="fas fa-truck"></i></div>
                            <div class="step-text">
                                <div class="step-label">En Route</div>
                                <div class="step-sublabel">Heading to orphanage</div>
                            </div>
                        </div>
                        <div class="step-item">
                            <div class="step-icon upcoming"><i class="fas fa-home"></i></div>
                            <div class="step-text">
                                <div class="step-label">Delivered</div>
                                <div class="step-sublabel">Awaiting delivery</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Refresh -->
                <div class="glass-card" style="padding: 16px 22px;">
                    <div class="card-title" style="margin-bottom:10px;"><i class="fas fa-sync-alt"></i> Auto Refresh</div>
                    <div class="refresh-bar"><div class="refresh-bar-fill"></div></div>
                    <div class="refresh-note">Location updates every 10 seconds</div>
                </div>

            </div><!-- /info-panel -->

            <!-- RIGHT Map -->
            <div class="map-container">
                <div class="map-header">
                    <div class="map-title"><i class="fas fa-map-marked-alt"></i> Live Map View</div>
                    <div class="live-badge"><div class="live-dot"></div> Live</div>
                </div>
                <div id="map"></div>
            </div>

        </div><!-- /tracking-panel -->

    </div><!-- /page-wrapper -->

    

    <!-- Scripts -->
    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    <script src="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.js"></script>

    <script>
        const orphanLat   = <%= orphanLat %>;
        const orphanLon   = <%= orphanLon %>;
        let   deliveryLat = <%= deliveryLat %>;
        let   deliveryLon = <%= deliveryLon %>;
        const orphanName  = "<%= orphanName %>";
        const deliveryName = "<%= deliveryName %>";
        const reqId = "<%= reqId %>";

        let map, orphanMarker, deliveryMarker, routeControl;

        /* Haversine distance km */
        function haversine(lat1, lon1, lat2, lon2) {
            const R = 6371;
            const dLat = (lat2 - lat1) * Math.PI / 180;
            const dLon = (lon2 - lon1) * Math.PI / 180;
            const a = Math.sin(dLat/2)**2 + Math.cos(lat1*Math.PI/180)*Math.cos(lat2*Math.PI/180)*Math.sin(dLon/2)**2;
            return R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
        }

        function updateETA(dLat, dLon) {
            const dist = haversine(dLat, dLon, orphanLat, orphanLon);
            const avgSpeed = 30;
            const etaMins  = Math.round((dist / avgSpeed) * 60);
            const now = new Date();
            now.setMinutes(now.getMinutes() + etaMins);
            const arrivalStr = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });

            document.getElementById('etaMinutes').textContent    = etaMins;
            document.getElementById('etaArrivalTime').textContent = '🕐 Arrives around ' + arrivalStr;
            document.getElementById('statEta').textContent        = etaMins;
            document.getElementById('statDist').textContent       = dist.toFixed(1);

            if (dist < 0.5) {
                document.getElementById('statStatus').textContent = 'Arriving!';
                document.getElementById('statStatus').style.color = '#38ef7d';
            }
        }

        function initMap() {
            map = L.map('map').setView([orphanLat, orphanLon], 11);

            /* Bright colorful tile */
            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19,
                attribution: '© OpenStreetMap'
            }).addTo(map);

            const orphanIcon = L.divIcon({
                html: `<div style="
                    background: linear-gradient(135deg,#38ef7d,#11998e);
                    width:42px; height:42px; border-radius:50%;
                    display:flex; align-items:center; justify-content:center;
                    font-size:22px; border:3px solid white;
                    box-shadow:0 4px 16px rgba(56,239,125,0.7);">🏠</div>`,
                iconSize: [42, 42], iconAnchor: [21, 42], popupAnchor: [0, -45],
                className: ''
            });

            const deliveryIcon = L.divIcon({
                html: `<div style="
                    background: linear-gradient(135deg,#f7971e,#ffd200);
                    width:42px; height:42px; border-radius:50%;
                    display:flex; align-items:center; justify-content:center;
                    font-size:22px; border:3px solid white;
                    box-shadow:0 4px 16px rgba(247,151,30,0.7);
                    animation: markerBounce 1.5s ease-in-out infinite;">🚚</div>
                    <style>@keyframes markerBounce{0%,100%{transform:translateY(0)}50%{transform:translateY(-6px)}}</style>`,
                iconSize: [42, 42], iconAnchor: [21, 42], popupAnchor: [0, -45],
                className: ''
            });

            orphanMarker = L.marker([orphanLat, orphanLon], { icon: orphanIcon })
                .addTo(map)
                .bindPopup(`<div style="font-family:Nunito,sans-serif;padding:6px">
                    <b style="color:#11998e;font-size:14px">🏠 ${orphanName}</b><br>
                    <span style="color:#666;font-size:12px">Destination Orphanage</span>
                </div>`);

            deliveryMarker = L.marker([deliveryLat, deliveryLon], { icon: deliveryIcon })
                .addTo(map)
                .bindPopup(`<div style="font-family:Nunito,sans-serif;padding:6px">
                    <b style="color:#f7971e;font-size:14px">🚚 ${deliveryName}</b><br>
                    <span style="color:#666;font-size:12px">Delivery Agent • En Route</span>
                </div>`)
                .openPopup();

            drawRoute(deliveryLat, deliveryLon, orphanLat, orphanLon);
            updateETA(deliveryLat, deliveryLon);
        }

        function drawRoute(dLat, dLon, oLat, oLon) {
            if (routeControl) map.removeControl(routeControl);

            routeControl = L.Routing.control({
                waypoints: [L.latLng(dLat, dLon), L.latLng(oLat, oLon)],
                createMarker: function(i) { return i === 0 ? deliveryMarker : orphanMarker; },
                routeWhileDragging: false,
                draggableWaypoints: false,
                addWaypoints: false,
                lineOptions: {
                    styles: [
                        { color: '#fff',    weight: 7, opacity: 0.6 },
                        { color: '#f7971e', weight: 5, opacity: 0.95 },
                        { color: '#ffd200', weight: 2, opacity: 0.7, dashArray: '8,12' }
                    ]
                }
            }).addTo(map);

            map.fitBounds(L.latLngBounds([[dLat,dLon],[oLat,oLon]]).pad(0.3));
        }

        /* Countdown */
        let countdown = 10;
        setInterval(() => {
            countdown--;
            if (countdown <= 0) countdown = 10;
            document.getElementById('statRefresh').textContent = countdown + 's';
        }, 1000);

        /* Auto refresh */
        function refreshDeliveryLocation() {
            fetch("track_location_update.jsp?reqId=" + reqId)
                .then(res => res.json())
                .then(data => {
                    deliveryLat = parseFloat(data.delivery_lat);
                    deliveryLon = parseFloat(data.delivery_lan);
                    deliveryMarker.setLatLng([deliveryLat, deliveryLon]).openPopup();
                    drawRoute(deliveryLat, deliveryLon, orphanLat, orphanLon);
                    updateETA(deliveryLat, deliveryLon);
                })
                .catch(err => console.log("Update error:", err));
        }

        initMap();
        setInterval(refreshDeliveryLocation, 10000);
    </script>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
