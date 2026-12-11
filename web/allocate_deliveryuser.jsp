<%@page import="Connection.DbConnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Food Waste Management - Allocate Delivery</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    <link rel="stylesheet" href="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --green-dark: #1a6b2e;
            --green-mid: #28a745;
            --green-light: #eaf7ea;
            --accent: #f0c14b;
            --accent-dark: #d4a017;
            --blue: #0164F9;
            --text: #222;
            --white: #fff;
            --shadow: 0 4px 18px rgba(0,0,0,0.10);
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            background: linear-gradient(135deg, #eaf7ea 0%, #d4edda 100%);
            color: var(--text);
            font-family: 'Poppins', Arial, sans-serif;
            min-height: 100vh;
        }

        /* ===== NAVBAR ===== */
        .navbar {
            background-color: #1a2a1a !important;
            padding: 12px 30px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.18);
        }
        .navbar-brand {
            font-family: 'Poppins', sans-serif;
            font-weight: 700;
            font-size: 1.2em;
            color: var(--accent) !important;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .navbar-brand img { height: 46px; border-radius: 6px; }
        .navbar-nav .nav-item { margin: 0 6px; }
        .navbar-dark .navbar-nav .nav-link { color: #e0e0e0 !important; font-size: 1em; font-weight: 500; padding: 8px 14px; border-radius: 6px; transition: all 0.2s; }
        .navbar-dark .navbar-nav .nav-link:hover { color: var(--accent) !important; background: rgba(240,193,75,0.12); }
        .navbar-dark .navbar-nav .nav-link.active { background-color: var(--accent) !important; color: #222 !important; font-weight: 700; }
        .dropdown-menu { border-radius: 8px; box-shadow: var(--shadow); border: none; padding: 6px 0; }
        .dropdown-item:hover { background: var(--green-light); color: var(--green-dark); }

        /* ===== MAIN CONTAINER ===== */
        .main-wrapper {
            max-width: 1050px;
            margin: 36px auto 80px auto;
            padding: 0 18px;
        }

        .page-title {
            text-align: center;
            font-size: 1.7em;
            font-weight: 700;
            color: var(--green-dark);
            margin-bottom: 22px;
            letter-spacing: 0.5px;
        }
        .page-title span {
            display: inline-block;
            border-bottom: 3px solid var(--accent);
            padding-bottom: 4px;
        }

        .card-form {
            background: var(--white);
            border-radius: 14px;
            box-shadow: var(--shadow);
            padding: 32px 28px;
        }

        /* ===== TABLE ===== */
        .info-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 0;
        }
        .info-table td {
            padding: 9px 14px;
            border: 1px solid #e0e0e0;
            font-size: 0.95em;
            vertical-align: middle;
        }
        .info-table td:first-child {
            background: #f3f8f3;
            font-weight: 600;
            color: var(--green-dark);
            width: 34%;
        }
        .info-table .form-control {
            border: none;
            background: transparent;
            font-size: 0.97em;
            padding: 3px 6px;
            color: #333;
        }
        .info-table select.form-control {
            border: 1px solid #c8e6c9;
            background: var(--white);
            border-radius: 6px;
            padding: 6px 10px;
        }

        /* ===== NEAREST BADGE ===== */
        .nearest-badge {
            display: inline-block;
            background: #28a745;
            color: #fff;
            font-size: 0.72em;
            font-weight: 700;
            border-radius: 20px;
            padding: 2px 8px;
            margin-left: 8px;
            vertical-align: middle;
            letter-spacing: 0.3px;
        }

        /* ===== DISTANCE CARDS ===== */
        .distance-section {
            display: flex;
            gap: 18px;
            margin: 22px 0 8px 0;
            flex-wrap: wrap;
        }
        .dist-card {
            flex: 1;
            min-width: 210px;
            background: linear-gradient(135deg, #f3f8f3 0%, #e8f5e9 100%);
            border-radius: 12px;
            border: 1.5px solid #c8e6c9;
            padding: 16px 20px;
            display: flex;
            align-items: center;
            gap: 14px;
            box-shadow: 0 2px 8px rgba(40,167,69,0.08);
        }
        .dist-card .dist-icon {
            font-size: 2.1em;
        }
        .dist-card .dist-info label {
            font-size: 0.78em;
            font-weight: 600;
            color: #555;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 2px;
            display: block;
        }
        .dist-card .dist-info .dist-value {
            font-size: 1.3em;
            font-weight: 700;
            color: var(--green-dark);
        }
        .dist-card .dist-info .dist-route {
            font-size: 0.8em;
            color: #666;
            margin-top: 1px;
        }
        .dist-card.total {
            background: linear-gradient(135deg, #fff8e1 0%, #fff3cd 100%);
            border-color: var(--accent);
        }
        .dist-card.total .dist-value { color: #b8860b; }

        /* ===== MAP ===== */
        #map {
            height: 480px;
            border-radius: 12px;
            margin-top: 18px;
            border: 2px solid #c8e6c9;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }

        /* ===== SUBMIT BTN ===== */
        .btn-allocate {
            background: linear-gradient(90deg, var(--green-dark) 0%, var(--green-mid) 100%);
            color: #fff;
            font-size: 1.05em;
            font-weight: 700;
            padding: 11px 44px;
            border: none;
            border-radius: 8px;
            margin-top: 24px;
            letter-spacing: 0.5px;
            transition: all 0.2s;
            box-shadow: 0 3px 10px rgba(26,107,46,0.18);
            cursor: pointer;
        }
        .btn-allocate:hover {
            background: linear-gradient(90deg, #155220 0%, #1e7e34 100%);
            transform: translateY(-1px);
        }

        /* ===== LEAFLET ROUTING PANEL ===== */
        .leaflet-routing-container {
            background: #fff !important;
            border-radius: 10px !important;
            box-shadow: var(--shadow) !important;
            font-family: 'Poppins', sans-serif !important;
            font-size: 0.88em !important;
            max-height: 260px;
            overflow-y: auto;
        }
        .leaflet-routing-alt h2 { font-size: 1em !important; color: var(--green-dark) !important; }

        /* ===== FOOTER ===== */
        .footer {
            background-color: #1a2a1a;
            color: #aaa;
            padding: 12px;
            text-align: center;
            position: fixed;
            bottom: 0;
            width: 100%;
            font-size: 0.88em;
            letter-spacing: 0.2px;
        }

        /* ===== SECTION DIVIDER ===== */
        .section-label {
            font-size: 0.82em;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #888;
            margin: 18px 0 8px 2px;
        }

        @media (max-width: 600px) {
            .card-form { padding: 16px 8px; }
            .distance-section { flex-direction: column; }
        }
    </style>
</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-md navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="#">
            <img src="IMAGES/LOGO.jpg" alt="Logo"> Admin Dashboard
        </a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="admin_home.jsp">Home</a></li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="approvalDropdown" role="button" data-toggle="dropdown">Approval</a>
                    <div class="dropdown-menu">
                        <a class="dropdown-item" href="USER_req.jsp">Donor Approval</a>
                        <a class="dropdown-item" href="hotel_req.jsp">Hotel Approval</a>
                        <a class="dropdown-item" href="ORPHANAGE_req.jsp">Orphanage Approvals</a>
                    </div>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link active dropdown-toggle" href="#" id="requestDropdown" role="button" data-toggle="dropdown">Orphan Requests</a>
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

<!-- ===== MAIN ===== -->
<div class="main-wrapper">
    <div class="page-title"><span>🚚 Allocate Delivery Person</span></div>

    <div class="card-form">
        <form action="allocate_deliveryuser" method="post" enctype="multipart/form-data">

            <!-- ======= HIDDEN DB VALUES ======= -->
            <%
                DbConnection db = new DbConnection();
                String SID = request.getParameter("SID");

                // Fetch all delivery persons for JS distance calc
                ResultSet rsDel = db.Select("SELECT ID, dname, mail, address, lat, lan FROM add_deliveryperson ");
                StringBuilder deliveryJsonArr = new StringBuilder("[");
                while(rsDel.next()) {
                    deliveryJsonArr.append("{")
                        .append("\"id\":\"").append(rsDel.getString("ID")).append("\",")
                        .append("\"dname\":\"").append(rsDel.getString("dname").replace("\"","'")).append("\",")
                        .append("\"mail\":\"").append(rsDel.getString("mail").replace("\"","'")).append("\",")
                        .append("\"address\":\"").append(rsDel.getString("address").replace("\"","'")).append("\",")
                        .append("\"lat\":").append(rsDel.getString("lat")).append(",")
                        .append("\"lan\":").append(rsDel.getString("lan"))
                        .append("},");
                }
                String deliveryJson = deliveryJsonArr.toString();
                if(deliveryJson.endsWith(",")) deliveryJson = deliveryJson.substring(0, deliveryJson.length()-1);
                deliveryJson += "]";
            %>

            <!-- Request Info -->
            <div class="section-label">📋 Request Information</div>
            <table class="info-table">
            <%
                ResultSet rs1 = db.Select("SELECT * FROM user_reqorphnage WHERE SID='" + SID + "'");
                while(rs1.next()) {
            %>
                <tr>
                    <td>Request ID</td>
                    <td><input type="text" name="SID" class="form-control" value="<%=rs1.getInt("SID")%>" readonly></td>
                </tr>
                <tr>
                    <td>Donor Name</td>
                    <td><input type="text" name="f_name" class="form-control" value="<%=rs1.getString("f_name")%>" readonly></td>
                </tr>
                <tr>
                    <td>Donor Email</td>
                    <td><input type="text" name="Mail_id" class="form-control" value="<%=rs1.getString("Mail_id")%>" readonly></td>
                </tr>
                <tr>
                    <td>Donor Phone</td>
                    <td><input type="text" name="number" class="form-control" value="<%=rs1.getString("number")%>" readonly></td>
                </tr>
                <tr>
                    <td>Donor Location</td>
                    <td><input type="text" name="loc1" class="form-control" value="<%=rs1.getString("loc1")%>" readonly></td>
                </tr>
                <input type="hidden" name="lat" value="<%=rs1.getString("lat")%>">
                <input type="hidden" name="lan" value="<%=rs1.getString("lan")%>">
                <tr>
                    <td>Food Type</td>
                    <td><input type="text" name="FTYPE" class="form-control" value="<%=rs1.getString("FTYPE")%>" readonly></td>
                </tr>
                <tr>
                    <td>Food Item</td>
                    <td><input type="text" name="fitem" class="form-control" value="<%=rs1.getString("fitem")%>" readonly></td>
                </tr>
            </table>

            <div class="section-label" style="margin-top:20px;">🏠 Orphanage Information</div>
            <table class="info-table">
                <tr>
                    <td>Orphanage Name</td>
                    <td><input type="text" name="fname" class="form-control" value="<%=rs1.getString("fname")%>" readonly></td>
                </tr>
                <tr>
                    <td>Orphanage Phone</td>
                    <td><input type="text" name="num" class="form-control" value="<%=rs1.getString("num")%>" readonly></td>
                </tr>
                <tr>
                    <td>Orphanage Email</td>
                    <td><input type="text" name="Mailid" class="form-control" value="<%=rs1.getString("Mailid")%>" readonly></td>
                </tr>
                <tr>
                    <td>Orphanage Address</td>
                    <td><input type="text" name="add" class="form-control" value="<%=rs1.getString("add")%>" readonly></td>
                </tr>
                <input type="hidden" name="orphan_lat" value="<%=rs1.getString("orphan_lat")%>">
                <input type="hidden" name="orphan_lan" value="<%=rs1.getString("orphan_lan")%>">
            <%  } %>

            <div class="section-label" style="margin-top:20px;">🧑‍💼 Delivery Person Assignment</div>
            <table class="info-table">
                <tr>
                    <td>Select Delivery Person</td>
                    <td>
                        <select id="dname" name="dname" class="form-control" required onchange="updateDeliveryDetails()">
                            <option value="">-- Select Delivery Person --</option>
                            <!-- Options populated by JS sorted by nearest -->
                        </select>
                        <small id="nearest-hint" style="color:#28a745;font-weight:600;margin-top:4px;display:block;"></small>
                    </td>
                </tr>
                <tr>
                    <td>Delivery Email</td>
                    <td><input type="text" id="mail" class="form-control" name="mail" readonly></td>
                </tr>
                <tr>
                    <td>Delivery Address</td>
                    <td><input type="text" id="dadd" class="form-control" name="dadd" readonly></td>
                </tr>
                <input type="hidden" id="dlat" name="delivery_lat">
                <input type="hidden" id="dlon" name="delivery_lan">
            </table>

            <!-- ===== DISTANCE CARDS ===== -->
            <div class="distance-section">
                <div class="dist-card" id="dist-card-1">
                    <div class="dist-icon">🚴</div>
                    <div class="dist-info">
                        <label>Delivery → Donor</label>
                        <div class="dist-value" id="dist-d2donor">— km</div>
                        <div class="dist-route" id="dist-d2donor-sub">Select a delivery person</div>
                    </div>
                </div>
                <div class="dist-card" id="dist-card-2">
                    <div class="dist-icon">🍱</div>
                    <div class="dist-info">
                        <label>Donor → Orphanage</label>
                        <div class="dist-value" id="dist-donor2orphan">— km</div>
                        <div class="dist-route" id="dist-donor2orphan-sub">Calculated on route</div>
                    </div>
                </div>
                <div class="dist-card total" id="dist-card-total">
                    <div class="dist-icon">📍</div>
                    <div class="dist-info">
                        <label>Total Route Distance</label>
                        <div class="dist-value" id="dist-total">— km</div>
                        <div class="dist-route">Full delivery journey</div>
                    </div>
                </div>
            </div>

            <!-- ===== MAP ===== -->
            <div id="map"></div>

            <center>
                <button type="submit" class="btn-allocate">✅ ALLOCATE DELIVERY</button>
            </center>

        </form>
    </div>
</div>

<!-- ===== FOOTER ===== -->
<div class="footer">
    &copy; 2025 Food Waste Management System &mdash; Admin Panel
</div>

<!-- ===== SCRIPTS ===== -->
<script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
<script src="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.js"></script>

<script>
// ===== DELIVERY PERSONS DATA FROM JSP =====
var deliveryPersons = <%=deliveryJson%>;

// ===== COORDINATES FROM HIDDEN FIELDS =====
var donorLat  = parseFloat(document.getElementsByName("lat")[0].value);
var donorLon  = parseFloat(document.getElementsByName("lan")[0].value);
var orphanLat = parseFloat(document.getElementsByName("orphan_lat")[0].value);
var orphanLon = parseFloat(document.getElementsByName("orphan_lan")[0].value);

// ===== HAVERSINE DISTANCE (straight-line km) =====
function haversine(lat1, lon1, lat2, lon2) {
    var R = 6371;
    var dLat = (lat2 - lat1) * Math.PI / 180;
    var dLon = (lon2 - lon1) * Math.PI / 180;
    var a = Math.sin(dLat/2)*Math.sin(dLat/2) +
            Math.cos(lat1*Math.PI/180)*Math.cos(lat2*Math.PI/180)*
            Math.sin(dLon/2)*Math.sin(dLon/2);
    return R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
}

// ===== SORT DELIVERY PERSONS BY DISTANCE FROM DONOR =====
deliveryPersons.forEach(function(p) {
    p.distFromDonor = haversine(parseFloat(p.lat), parseFloat(p.lan), donorLat, donorLon);
});
deliveryPersons.sort(function(a, b) { return a.distFromDonor - b.distFromDonor; });

// ===== POPULATE SELECT =====
var select = document.getElementById("dname");
deliveryPersons.forEach(function(p, i) {
    var opt = document.createElement("option");
    opt.value = p.dname;
    opt.dataset.email   = p.mail;
    opt.dataset.add     = p.address;
    opt.dataset.lat     = p.lat;
    opt.dataset.lon     = p.lan;
    opt.dataset.dist    = p.distFromDonor.toFixed(1);
    var nearTag = (i === 0) ? " ⭐ NEAREST" : "";
    opt.textContent = p.dname + " — " + p.distFromDonor.toFixed(1) + " km from donor" + nearTag;
    select.appendChild(opt);
});

// Hint
if(deliveryPersons.length > 0) {
    document.getElementById("nearest-hint").textContent =
        "⭐ Nearest: " + deliveryPersons[0].dname + " (" + deliveryPersons[0].distFromDonor.toFixed(1) + " km away)";
}

// ===== MAP INIT =====
var map = L.map('map').setView([donorLat, donorLon], 7);
L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '© OpenStreetMap contributors'
}).addTo(map);

// Custom icons
function makeIcon(url) {
    return L.icon({ iconUrl: url, iconSize:[38,38], iconAnchor:[19,38], popupAnchor:[0,-36] });
}
var donorIcon    = makeIcon('IMAGES/user.png');
var orphanIcon   = makeIcon('IMAGES/map.png');
var deliveryIcon = makeIcon('IMAGES/delivery.png');

// Fixed markers
var donorMarker  = L.marker([donorLat, donorLon],   {icon: donorIcon}).addTo(map).bindPopup("<b>📦 Donor Location</b>");
var orphanMarker = L.marker([orphanLat, orphanLon], {icon: orphanIcon}).addTo(map).bindPopup("<b>🏠 Orphanage Location</b>");
var deliveryMarker = null;
var routeControl   = null;

// Open donor popup by default
donorMarker.openPopup();

// ===== UPDATE DELIVERY DETAILS & ROUTE =====
window.updateDeliveryDetails = function() {
    var sel = document.getElementById("dname");
    var opt = sel.options[sel.selectedIndex];
    if(!opt || !opt.dataset.lat) return;

    var dLat = parseFloat(opt.dataset.lat);
    var dLon = parseFloat(opt.dataset.lon);

    document.getElementById("mail").value = opt.dataset.email || '';
    document.getElementById("dadd").value = opt.dataset.add  || '';
    document.getElementById("dlat").value = dLat;
    document.getElementById("dlon").value = dLon;

    // Straight-line distances
    var d2donor    = haversine(dLat, dLon, donorLat, donorLon);
    var donorOrphan= haversine(donorLat, donorLon, orphanLat, orphanLon);
    var total      = d2donor + donorOrphan;

    document.getElementById("dist-d2donor").textContent      = d2donor.toFixed(2) + " km";
    document.getElementById("dist-d2donor-sub").textContent  = "Approx. straight-line distance";
    document.getElementById("dist-donor2orphan").textContent = donorOrphan.toFixed(2) + " km";
    document.getElementById("dist-donor2orphan-sub").textContent = "Pickup to drop-off";
    document.getElementById("dist-total").textContent        = total.toFixed(2) + " km";

    // Delivery marker
    if(deliveryMarker) {
        deliveryMarker.setLatLng([dLat, dLon]).bindPopup("<b>🚴 " + opt.value + "</b>").openPopup();
    } else {
        deliveryMarker = L.marker([dLat, dLon], {icon: deliveryIcon}).addTo(map)
            .bindPopup("<b>🚴 " + opt.value + "</b>").openPopup();
    }

    // Remove previous route
    if(routeControl) { map.removeControl(routeControl); routeControl = null; }

    // Draw route: Delivery → Donor → Orphan
    routeControl = L.Routing.control({
        waypoints: [
            L.latLng(dLat, dLon),
            L.latLng(donorLat, donorLon),
            L.latLng(orphanLat, orphanLon)
        ],
        createMarker: function(i, wp) {
            if(i===0) return deliveryMarker;
            if(i===1) return donorMarker;
            if(i===2) return orphanMarker;
        },
        routeWhileDragging: false,
        draggableWaypoints: false,
        addWaypoints: false,
        show: true,
        lineOptions: {
            styles: [{color:'#1a6b2e', opacity:0.85, weight:5}]
        }
    }).addTo(map);

    // Update distance cards with road distance from routing
    routeControl.on('routesfound', function(e) {
        var routes = e.routes;
        if(routes && routes.length > 0) {
            var totalRoad = routes[0].summary.totalDistance / 1000;

            // Try to get segment distances
            var coords = routes[0].coordinates;
            // Estimate segment: first half = delivery to donor, second = donor to orphan
            // Use waypoint indices if available
            var wp = routes[0].waypointIndices;
            if(wp && wp.length >= 3) {
                var seg1 = 0, seg2 = 0;
                for(var i = wp[0]; i < wp[1]; i++) {
                    seg1 += haversineCoords(coords[i], coords[i+1]);
                }
                for(var j = wp[1]; j < wp[2]; j++) {
                    seg2 += haversineCoords(coords[j], coords[j+1]);
                }
                document.getElementById("dist-d2donor").textContent      = seg1.toFixed(2) + " km";
                document.getElementById("dist-d2donor-sub").textContent  = "Road distance";
                document.getElementById("dist-donor2orphan").textContent = seg2.toFixed(2) + " km";
                document.getElementById("dist-donor2orphan-sub").textContent = "Road distance";
                document.getElementById("dist-total").textContent        = totalRoad.toFixed(2) + " km";
            } else {
                document.getElementById("dist-total").textContent = totalRoad.toFixed(2) + " km (road)";
            }
        }
    });

    // Fit map bounds
    map.fitBounds(L.latLngBounds([
        [dLat, dLon],
        [donorLat, donorLon],
        [orphanLat, orphanLon]
    ]).pad(0.18));
};

function haversineCoords(c1, c2) {
    return haversine(c1.lat, c1.lng, c2.lat, c2.lng);
}

// Auto-select nearest person
window.addEventListener("DOMContentLoaded", function() {
    if(deliveryPersons.length > 0) {
        var sel = document.getElementById("dname");
        // Find option matching nearest dname
        for(var i=0; i<sel.options.length; i++) {
            if(sel.options[i].value === deliveryPersons[0].dname) {
                sel.selectedIndex = i;
                break;
            }
        }
        updateDeliveryDetails();
    }
});
</script>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
