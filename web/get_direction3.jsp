<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clothes Delivery Route - Directions</title>

    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --seg1:  #7b1fa2;   /* purple theme for clothes */
            --seg2:  #1a73e8;
            --pick:  #7b1fa2;
            --drop:  #ea4335;
            --bg:    #f0f4f8;
            --card:  #ffffff;
            --bdr:   #dde3ec;
            --txt:   #1f2937;
            --txt2:  #4b5563;
            --txt3:  #9ca3af;
        }

        *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }
        html, body { height:100%; overflow:hidden; }
        body { font-family:'Poppins',sans-serif; background:var(--bg); color:var(--txt); display:flex; flex-direction:column; }

        /* ─── TOP BAR ─────────────────────────────────── */
        .topbar {
            height:54px; flex-shrink:0;
            background:var(--card); border-bottom:2px solid var(--bdr);
            box-shadow:0 2px 8px rgba(0,0,0,.08);
            display:flex; align-items:center; justify-content:space-between;
            padding:0 18px; z-index:200;
        }
        .tb-left { display:flex; align-items:center; gap:10px; }
        .tb-icon {
            width:34px; height:34px; border-radius:8px;
            background:linear-gradient(135deg,#7b1fa2,#4a148c);
            display:flex; align-items:center; justify-content:center;
            color:#fff; font-size:.95rem;
        }
        .tb-title { font-size:.95rem; font-weight:700; }
        .tb-sub   { font-size:.63rem; color:var(--txt3); }
        .btn-back {
            display:inline-flex; align-items:center; gap:6px;
            padding:6px 13px; border-radius:7px;
            background:#f3f4f6; border:1px solid var(--bdr);
            color:var(--txt2); font-family:'Poppins',sans-serif;
            font-weight:600; font-size:.75rem; text-decoration:none; transition:.15s;
        }
        .btn-back:hover { background:#7b1fa2; color:#fff; border-color:#7b1fa2; text-decoration:none; }
        .live-badge {
            display:inline-flex; align-items:center; gap:6px;
            padding:4px 10px; border-radius:20px;
            background:#f3e5f5; border:1px solid #ce93d8;
            font-size:.63rem; font-weight:600; letter-spacing:1px; text-transform:uppercase; color:#6a1b9a;
        }
        .live-dot { width:7px; height:7px; border-radius:50%; background:#8e24aa; animation:blink 1.4s infinite; }
        @keyframes blink { 0%,100%{opacity:1} 50%{opacity:.2} }

        /* ─── INFO STRIP ──────────────────────────────── */
        .info-strip {
            flex-shrink:0;
            background:var(--card); border-bottom:1px solid var(--bdr);
            display:flex; flex-wrap:nowrap; overflow-x:auto;
        }
        .sc {
            flex:0 0 auto; min-width:170px; max-width:230px;
            padding:10px 14px; border-right:1px solid var(--bdr);
            display:flex; align-items:flex-start; gap:9px;
        }
        .sc:last-child { border-right:none; }
        .sc-num {
            width:30px; height:30px; border-radius:50%; flex-shrink:0;
            display:flex; align-items:center; justify-content:center;
            font-weight:700; font-size:.82rem; color:#fff;
            box-shadow:0 2px 6px rgba(0,0,0,.18);
        }
        .sc-detail { min-width:0; }
        .sc-tag  { font-size:.57rem; letter-spacing:1.4px; text-transform:uppercase; color:var(--txt3); margin-bottom:2px; }
        .sc-name { font-size:.82rem; font-weight:700; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
        .sc-addr { font-size:.66rem; color:#1a73e8; margin-top:2px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
        .sc-arrow { display:flex; align-items:center; padding:10px 2px; color:var(--txt3); font-size:.9rem; align-self:center; flex-shrink:0; }

        /* ─── STAT BAR ────────────────────────────────── */
        .stat-bar {
            flex-shrink:0;
            background:var(--card); border-bottom:1px solid var(--bdr);
            display:flex; flex-wrap:nowrap; overflow-x:auto;
        }
        .st {
            flex:0 0 auto; min-width:110px;
            padding:8px 14px; text-align:center; border-right:1px solid var(--bdr);
        }
        .st:last-child { border-right:none; }
        .st-num   { font-size:1.2rem; font-weight:700; color:#7b1fa2; line-height:1.1; }
        .st-label { font-size:.57rem; text-transform:uppercase; letter-spacing:1.4px; color:var(--txt3); margin-top:2px; }
        .leg-ind {
            flex:0 0 auto; min-width:160px;
            padding:6px 14px; border-right:1px solid var(--bdr);
            display:flex; align-items:center; gap:9px;
        }
        .leg-bar { width:4px; height:30px; border-radius:3px; flex-shrink:0; }
        .leg-lbl { font-size:.57rem; color:var(--txt3); text-transform:uppercase; letter-spacing:1px; }
        .leg-val { font-size:.82rem; font-weight:700; }
        .leg-sub { font-size:.63rem; color:var(--txt3); }

        /* ─── MAIN BODY ───────────────────────────────── */
        .main-body { flex:1; display:flex; overflow:hidden; }

        /* ─── SIDEBAR ─────────────────────────────────── */
        .sidebar {
            width:300px; min-width:260px; flex-shrink:0;
            background:var(--card); border-right:1px solid var(--bdr);
            display:flex; flex-direction:column; overflow:hidden;
        }
        .tab-row { display:flex; border-bottom:2px solid var(--bdr); flex-shrink:0; }
        .tab-btn {
            flex:1; padding:9px 4px; border:none; cursor:pointer;
            font-family:'Poppins',sans-serif; font-size:.67rem; font-weight:600;
            letter-spacing:.4px; text-transform:uppercase;
            background:#f8f9fa; color:var(--txt3); transition:.15s;
            border-bottom:3px solid transparent; margin-bottom:-2px;
        }
        .tab-btn.on { background:#fff; color:var(--txt); }
        .tab-btn.t1.on { border-bottom-color:#7b1fa2; }
        .tab-btn.t2.on { border-bottom-color:var(--seg2); }

        .tab-pane { display:none; flex-direction:column; flex:1; overflow:hidden; }
        .tab-pane.on { display:flex; }

        .pane-hdr {
            flex-shrink:0; padding:8px 14px;
            background:#faf5ff; border-bottom:1px solid var(--bdr);
        }
        .pane-hdr-title { font-size:.67rem; font-weight:700; text-transform:uppercase; letter-spacing:1px; }
        .pane-hdr-sub   { font-size:.63rem; color:var(--txt3); margin-top:1px; }

        /* scrollable step list */
        .step-scroll { flex:1; overflow-y:auto; overflow-x:hidden; }
        .step-scroll::-webkit-scrollbar { width:4px; }
        .step-scroll::-webkit-scrollbar-track { background:#f0f4f8; }
        .step-scroll::-webkit-scrollbar-thumb { background:#cbd5e0; border-radius:3px; }
        .step-scroll::-webkit-scrollbar-thumb:hover { background:#7b1fa2; }

        .step-item {
            display:flex; align-items:flex-start; gap:10px;
            padding:9px 14px; border-bottom:1px solid var(--bdr);
            transition:background .12s;
        }
        .step-item:last-child { border-bottom:none; }
        .step-item:hover { background:#faf5ff; }
        .step-ic {
            width:28px; height:28px; border-radius:50%; flex-shrink:0;
            display:flex; align-items:center; justify-content:center;
            font-size:.75rem; color:#fff;
        }
        .ic-start { background:#7b1fa2; }
        .ic-end   { background:#ea4335; }
        .ic-turn  { background:#1a73e8; }
        .ic-uturn { background:#ea4335; }
        .ic-other { background:#78909c; }
        .ic-s1    { background:#7b1fa2; }   /* leg-1 purple */

        .step-body { flex:1; min-width:0; }
        .step-txt  { font-size:.74rem; font-weight:500; color:var(--txt); line-height:1.35; }
        .step-sub  { font-size:.63rem; color:var(--txt3); margin-top:2px; }

        .no-steps { padding:26px 16px; text-align:center; color:var(--txt3); font-size:.75rem; }
        .no-steps i { font-size:1.6rem; display:block; margin-bottom:8px; opacity:.35; }

        /* ─── MAP ─────────────────────────────────────── */
        .map-wrap { flex:1; position:relative; overflow:hidden; }
        #map { width:100%; height:100%; }

        .loader {
            position:absolute; inset:0; z-index:500;
            background:rgba(240,244,248,.94);
            display:flex; flex-direction:column;
            align-items:center; justify-content:center; gap:12px;
        }
        .loader.hidden { display:none; }
        .spinner {
            width:42px; height:42px; border:4px solid #dde3ec;
            border-top-color:#7b1fa2; border-radius:50%;
            animation:spin .8s linear infinite;
        }
        @keyframes spin { to{transform:rotate(360deg)} }
        .loader-txt { font-weight:600; color:#7b1fa2; font-size:.88rem; }
        .loader-sub { font-size:.68rem; color:var(--txt3); }

        .gps-pill {
            position:absolute; bottom:12px; left:50%; transform:translateX(-50%);
            z-index:400; background:rgba(255,255,255,.97);
            border:1px solid #ce93d8; border-radius:30px; padding:6px 14px;
            display:flex; align-items:center; gap:8px;
            font-size:.68rem; color:#6a1b9a;
            box-shadow:0 2px 10px rgba(0,0,0,.1); white-space:nowrap;
        }

        /* ─── ERROR ───────────────────────────────────── */
        .err-box {
            margin:40px auto; max-width:440px;
            background:var(--card); border:1px solid #e1bee7;
            border-radius:12px; padding:28px 24px; text-align:center;
            box-shadow:0 4px 20px rgba(0,0,0,.12);
        }
        .err-box i { font-size:2rem; color:#7b1fa2; margin-bottom:10px; display:block; }
        .err-box p { font-size:.82rem; color:var(--txt2); line-height:1.7; }
        .err-box a {
            display:inline-block; margin-top:14px; padding:8px 18px;
            background:#7b1fa2; color:#fff; border-radius:7px;
            text-decoration:none; font-weight:600; font-size:.82rem;
        }
        .err-box a:hover { background:#4a148c; text-decoration:none; }

        .leaflet-popup-content-wrapper {
            border-radius:10px !important;
            font-family:'Poppins',sans-serif !important;
            box-shadow:0 4px 24px rgba(0,0,0,.14) !important;
        }

        @media(max-width:700px){
            .main-body { flex-direction:column; }
            .sidebar { width:100%; min-width:unset; height:240px; border-right:none; border-top:1px solid var(--bdr); }
            .info-strip .sc-arrow { display:none; }
        }
    </style>
</head>
<body>

<%-- ══ JSP: fetch clothes delivery row by id ══ --%>
<%
    String sno   = request.getParameter("s_no");
    Integer uid  = (Integer) session.getAttribute("U_Id");
    String uname = (String)  session.getAttribute("User");

    if (uid == null || uname == null) {
        session.setAttribute("msg","Session Out Please Login");
        response.sendRedirect("usrhome.jsp"); return;
    }
    if (sno == null || sno.trim().isEmpty()) {
        session.setAttribute("msg","Invalid delivery reference.");
        response.sendRedirect("viewuser_allocatecloth.jsp"); return;
    }

    DbConnection db = new DbConnection();
    // Clothes table uses id as primary key and f_name for donor name
    ResultSet rd = db.Select("SELECT * FROM allocate_deliveryclothes WHERE id='" + sno + "'");

    String donorName="", donorNum="", donorAddr="";
    String ftypeVal="",  fitemVal="";
    String orphName="",  orphNum="",  orphAddr="";
    String dname="";
    String donorLat="0", donorLon="0", orphLat="0", orphLon="0";
    boolean found = false;

    if (rd.next()) {
        found     = true;
        donorName = rd.getString("f_name")     != null ? rd.getString("f_name")     : "";
        donorNum  = rd.getString("number")      != null ? rd.getString("number")      : "";
        donorAddr = rd.getString("loc1")        != null ? rd.getString("loc1")        : "";
        ftypeVal  = rd.getString("FTYPE")       != null ? rd.getString("FTYPE")       : "";
        fitemVal  = rd.getString("fitem")       != null ? rd.getString("fitem")       : "";
        orphName  = rd.getString("fname")       != null ? rd.getString("fname")       : "";
        orphNum   = rd.getString("num")         != null ? rd.getString("num")         : "";
        orphAddr  = rd.getString("add")         != null ? rd.getString("add")         : "";
        dname     = rd.getString("dname")       != null ? rd.getString("dname")       : "";
        donorLat  = rd.getString("lat")         != null ? rd.getString("lat")         : "0";
        donorLon  = rd.getString("lan")         != null ? rd.getString("lan")         : "0";
        orphLat   = rd.getString("orphan_lat")  != null ? rd.getString("orphan_lat")  : "0";
        orphLon   = rd.getString("orphan_lan")  != null ? rd.getString("orphan_lan")  : "0";
    }

    boolean hasCoords = !donorLat.equals("0") && !donorLon.equals("0")
                     && !orphLat.equals("0")  && !orphLon.equals("0");

    String jsDN = donorName.replace("\\","\\\\").replace("\"","\\\"").replace("\n","").replace("\r","");
    String jsDA = donorAddr.replace("\\","\\\\").replace("\"","\\\"").replace("\n","").replace("\r","");
    String jsON = orphName .replace("\\","\\\\").replace("\"","\\\"").replace("\n","").replace("\r","");
    String jsOA = orphAddr .replace("\\","\\\\").replace("\"","\\\"").replace("\n","").replace("\r","");
    String jsDV = dname    .replace("\\","\\\\").replace("\"","\\\"").replace("\n","").replace("\r","");
%>

<!-- TOP BAR -->
<div class="topbar">
    <div class="tb-left">
        <div class="tb-icon"><i class="fas fa-tshirt"></i></div>
        <div>
            <div class="tb-title">Clothes Delivery Route</div>
            <div class="tb-sub">Food Waste Management &bull; Clothes Navigation</div>
        </div>
    </div>
    <div style="display:flex;align-items:center;gap:10px;">
        <div class="live-badge"><div class="live-dot"></div>Live</div>
        <a class="btn-back" href="viewuser_allocatecloth.jsp">
            <i class="fas fa-arrow-left"></i> Back
        </a>
    </div>
</div>

<% if (!found || !hasCoords) { %>
<!-- ERROR STATE -->
<div style="padding:30px 16px;overflow-y:auto;flex:1;">
    <div class="err-box">
        <i class="fas fa-<%= !found ? "exclamation-triangle" : "map-marked-alt" %>"></i>
        <% if (!found) { %>
        <p>Delivery record not found or you do not have permission to view it.</p>
        <% } else { %>
        <p>GPS coordinates are not set for this clothes delivery.<br><br>
           <strong>Donor:</strong> <%= donorName %><br>
           <strong>Orphanage:</strong> <%= orphName %><br><br>
           Please ask admin to update coordinates.
        </p>
        <% } %>
        <a href="viewuser_allocatecloth.jsp"><i class="fas fa-arrow-left"></i> Go Back</a>
    </div>
</div>

<% } else { %>

<!-- INFO STRIP -->
<div class="info-strip">

    <!-- Driver -->
    <div class="sc">
        <div class="sc-num" style="background:#7b1fa2;">
            <i class="fas fa-truck" style="font-size:.7rem;"></i>
        </div>
        <div class="sc-detail">
            <div class="sc-tag">Start</div>
            <div class="sc-name"><%= dname %></div>
            <div class="sc-addr" style="color:#7b1fa2;">Your GPS Location</div>
        </div>
    </div>
    <div class="sc-arrow"><i class="fas fa-chevron-right"></i></div>

    <!-- Donor pick-up -->
    <div class="sc">
        <div class="sc-num" style="background:#7b1fa2;">1</div>
        <div class="sc-detail">
            <div class="sc-tag">Pick-up &mdash; Donor</div>
            <div class="sc-name"><%= donorName %></div>
            <div class="sc-addr" style="color:var(--txt3);font-size:.63rem;">
                <i class="fas fa-phone" style="margin-right:3px;"></i><%= donorNum %>
            </div>
            <div class="sc-addr"><%= donorAddr %></div>
        </div>
    </div>
    <div class="sc-arrow"><i class="fas fa-chevron-right"></i></div>

    <!-- Orphanage drop-off -->
    <div class="sc">
        <div class="sc-num" style="background:var(--drop);">2</div>
        <div class="sc-detail">
            <div class="sc-tag">Drop-off &mdash; Orphanage</div>
            <div class="sc-name"><%= orphName %></div>
            <div class="sc-addr" style="color:var(--txt3);font-size:.63rem;">
                <i class="fas fa-phone" style="margin-right:3px;"></i><%= orphNum %>
            </div>
            <div class="sc-addr"><%= orphAddr %></div>
        </div>
    </div>

    <!-- Clothes chips -->
    <div class="sc" style="border-left:1px solid var(--bdr);flex-direction:column;justify-content:center;gap:6px;min-width:150px;">
        <span style="display:inline-flex;align-items:center;gap:5px;padding:3px 10px;border-radius:20px;
              font-size:.62rem;font-weight:600;background:#f3e5f5;color:#6a1b9a;border:1px solid #ce93d8;">
            <i class="fas fa-tshirt"></i> <%= ftypeVal %>
        </span>
        <span style="display:inline-flex;align-items:center;gap:5px;padding:3px 10px;border-radius:20px;
              font-size:.62rem;font-weight:600;background:#e3f2fd;color:#1565c0;border:1px solid #90caf9;">
            <i class="fas fa-box-open"></i> <%= fitemVal %>
        </span>
    </div>

</div>

<!-- STAT BAR -->
<div class="stat-bar">
    <div class="st"><div class="st-num" id="statTotal">—</div><div class="st-label">Total Dist</div></div>
    <div class="st"><div class="st-num" id="statTime">—</div><div class="st-label">Total Time</div></div>
    <div class="leg-ind">
        <div class="leg-bar" style="background:#7b1fa2;"></div>
        <div>
            <div class="leg-lbl">You &rarr; Donor</div>
            <div class="leg-val" id="leg1Dist">GPS&hellip;</div>
            <div class="leg-sub" id="leg1Time">&nbsp;</div>
        </div>
    </div>
    <div class="leg-ind" style="border-right:none;">
        <div class="leg-bar" style="background:var(--seg2);"></div>
        <div>
            <div class="leg-lbl">Donor &rarr; Orphanage</div>
            <div class="leg-val" id="leg2Dist">Calc&hellip;</div>
            <div class="leg-sub" id="leg2Time">&nbsp;</div>
        </div>
    </div>
</div>

<!-- MAIN BODY -->
<div class="main-body">

    <!-- SIDEBAR -->
    <div class="sidebar">
        <div class="tab-row">
            <button class="tab-btn t1 on" onclick="showTab(1)">
                <i class="fas fa-truck" style="color:#7b1fa2;margin-right:3px;"></i>
                You &rarr; Donor
            </button>
            <button class="tab-btn t2" onclick="showTab(2)">
                <i class="fas fa-home" style="color:var(--seg2);margin-right:3px;"></i>
                Donor &rarr; Orphanage
            </button>
        </div>

        <!-- LEG 1 PANE -->
        <div class="tab-pane on" id="pane1">
            <div class="pane-hdr">
                <div class="pane-hdr-title" style="color:#7b1fa2;">
                    Leg 1 &mdash; You &rarr; Donor
                </div>
                <div class="pane-hdr-sub" id="hdr1">Waiting for GPS&hellip;</div>
            </div>
            <div class="step-scroll" id="steps1">
                <div class="no-steps">
                    <i class="fas fa-location-crosshairs"></i>
                    Allow GPS access to see directions
                </div>
            </div>
        </div>

        <!-- LEG 2 PANE -->
        <div class="tab-pane" id="pane2">
            <div class="pane-hdr">
                <div class="pane-hdr-title" style="color:var(--seg2);">
                    Leg 2 &mdash; Donor &rarr; Orphanage
                </div>
                <div class="pane-hdr-sub" id="hdr2">Calculating&hellip;</div>
            </div>
            <div class="step-scroll" id="steps2">
                <div class="no-steps">
                    <i class="fas fa-spinner fa-spin"></i>
                    Loading directions&hellip;
                </div>
            </div>
        </div>
    </div>

    <!-- MAP -->
    <div class="map-wrap">
        <div class="loader" id="loader">
            <div class="spinner"></div>
            <div class="loader-txt">Getting Your Location&hellip;</div>
            <div class="loader-sub">Allow location access when prompted</div>
        </div>
        <div id="map"></div>
        <div class="gps-pill" id="gpsPill" style="display:none;">
            <i class="fas fa-satellite-dish"></i>
            <span id="gpsText">GPS Active</span>
        </div>
    </div>

</div><!-- /main-body -->

<% } %>

<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<% if (found && hasCoords) { %>
<script>
// ── Server data ───────────────────────────────────────────────
const DLAT = <%= donorLat %>, DLON = <%= donorLon %>;   // Donor (pick-up)
const OLAT = <%= orphLat  %>, OLON = <%= orphLon  %>;   // Orphanage (drop-off)
const DNAME  = "<%= jsDN %>", DADDR = "<%= jsDA %>";
const ONAME  = "<%= jsON %>", OADDR = "<%= jsOA %>";
const DRIVER = "<%= jsDV %>";

// ── Tabs ─────────────────────────────────────────────────────
function showTab(n) {
    [1,2].forEach(function(i){
        document.getElementById('pane'+i).classList.toggle('on', i===n);
        document.querySelectorAll('.tab-btn')[i-1].classList.toggle('on', i===n);
    });
}

// ── Pin icon (HTML div) ───────────────────────────────────────
function pin(bg, bdr, lbl, sz) {
    sz = sz || 34;
    return L.divIcon({
        className:'',
        html:'<div style="width:'+sz+'px;height:'+sz+'px;border-radius:50%;background:'+bg+
             ';border:3px solid '+bdr+';box-shadow:0 3px 10px rgba(0,0,0,.3),0 0 0 3px rgba(255,255,255,.6);'+
             'display:flex;align-items:center;justify-content:center;font-family:Poppins,sans-serif;'+
             'font-size:'+Math.round(sz*.4)+'px;font-weight:700;color:#fff;">'+lbl+'</div>',
        iconSize:[sz,sz], iconAnchor:[sz/2,sz], popupAnchor:[0,-(sz+4)]
    });
}
const pinDriver  = pin('#7b1fa2','#4a148c','&#128666;',40);
const pinPickup  = pin('#7b1fa2','#4a148c','1',34);
const pinDropoff = pin('#ea4335','#b71c1c','2',34);

// ── Map ──────────────────────────────────────────────────────
const map = L.map('map',{zoomControl:true})
              .setView([(DLAT+OLAT)/2,(DLON+OLON)/2],13);

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',{
    attribution:'&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
    maxZoom:19
}).addTo(map);

// Fixed markers
L.marker([DLAT,DLON],{icon:pinPickup}).addTo(map)
 .bindPopup(
    '<div style="font-family:Poppins,sans-serif;min-width:190px;padding:5px 3px;">'
   +'<div style="color:#7b1fa2;font-weight:700;font-size:.84rem;margin-bottom:5px;">&#128248; Stop 1 &mdash; Donor Pick-up</div>'
   +'<div style="font-weight:600;font-size:.88rem;">'+DNAME+'</div>'
   +'<div style="font-size:.72rem;color:#6b7280;margin-top:3px;">'+DADDR+'</div></div>');

L.marker([OLAT,OLON],{icon:pinDropoff}).addTo(map)
 .bindPopup(
    '<div style="font-family:Poppins,sans-serif;min-width:190px;padding:5px 3px;">'
   +'<div style="color:#ea4335;font-weight:700;font-size:.84rem;margin-bottom:5px;">&#127968; Stop 2 &mdash; Orphanage Drop-off</div>'
   +'<div style="font-weight:600;font-size:.88rem;">'+ONAME+'</div>'
   +'<div style="font-size:.72rem;color:#6b7280;margin-top:3px;">'+OADDR+'</div></div>');

// ── Helpers ───────────────────────────────────────────────────
function fd(m){ return m>=1000?(m/1000).toFixed(1)+' km':Math.round(m)+' m'; }
function ft(s){ var m=Math.round(s/60); return m>=60?(m/60).toFixed(1)+' hr':m+' min'; }

function stepMeta(type,mod){
    type=(type||'').toLowerCase(); mod=(mod||'').toLowerCase();
    if(type==='depart')  return {cls:'ic-start',fa:'fa-play-circle'};
    if(type==='arrive')  return {cls:'ic-end',  fa:'fa-flag-checkered'};
    if(mod.includes('uturn'))       return {cls:'ic-uturn',fa:'fa-undo'};
    if(mod.includes('sharp right')) return {cls:'ic-turn', fa:'fa-share'};
    if(mod.includes('right'))       return {cls:'ic-turn', fa:'fa-arrow-right'};
    if(mod.includes('sharp left'))  return {cls:'ic-turn', fa:'fa-reply'};
    if(mod.includes('left'))        return {cls:'ic-turn', fa:'fa-arrow-left'};
    if(mod.includes('straight'))    return {cls:'ic-other',fa:'fa-arrow-up'};
    if(type==='roundabout'||type==='rotary') return {cls:'ic-turn',fa:'fa-sync-alt'};
    if(type==='fork')    return {cls:'ic-other',fa:'fa-code-branch'};
    if(type==='merge')   return {cls:'ic-other',fa:'fa-compress-alt'};
    if(type.includes('ramp')) return {cls:'ic-other',fa:'fa-arrow-right'};
    return {cls:'ic-other',fa:'fa-circle'};
}

function humanStep(type,mod,name){
    type=(type||'').toLowerCase(); mod=(mod||'').toLowerCase();
    if(type==='depart')  return 'Start on '+(name||'the road');
    if(type==='arrive')  return 'Arrive at destination';
    if(mod.includes('uturn'))       return 'Make a U-turn onto '+(name||'road');
    if(mod.includes('sharp right')) return 'Turn sharp right onto '+(name||'road');
    if(mod.includes('right'))       return 'Turn right onto '+(name||'road');
    if(mod.includes('sharp left'))  return 'Turn sharp left onto '+(name||'road');
    if(mod.includes('left'))        return 'Turn left onto '+(name||'road');
    if(mod.includes('straight'))    return 'Continue straight on '+(name||'road');
    if(type==='roundabout'||type==='rotary') return 'Take roundabout exit onto '+(name||'road');
    if(type==='fork')    return 'Keep '+(mod||'straight')+' at fork onto '+(name||'road');
    if(type==='merge')   return 'Merge onto '+(name||'road');
    if(type.includes('ramp')) return 'Take ramp onto '+(name||'road');
    if(type==='end of road')  return 'At end of road turn '+(mod||'')+' onto '+(name||'road');
    return 'Continue on '+(name||'road');
}

function buildStepHtml(steps, leg){
    if(!steps||!steps.length)
        return '<div class="no-steps"><i class="fas fa-exclamation-circle"></i>No step data</div>';
    return steps.map(function(s){
        var t=s.maneuver?s.maneuver.type:'', m=s.maneuver?s.maneuver.modifier:'';
        var ic=stepMeta(t,m);
        var icCls=ic.cls+(leg===1&&ic.cls!=='ic-start'&&ic.cls!=='ic-end'?' ic-s1':'');
        var nm=(s.name&&s.name.trim())?s.name:'';
        var txt=humanStep(t,m,nm);
        var sub=(s.distance>0?fd(s.distance):'')+
                (s.distance>0&&s.duration>0?' &bull; ':'')+
                (s.duration>0?ft(s.duration):'');
        return '<div class="step-item">'
             + '<div class="step-ic '+icCls+'"><i class="fas '+ic.fa+'"></i></div>'
             + '<div class="step-body">'
             + '<div class="step-txt">'+txt+'</div>'
             + (sub?'<div class="step-sub">'+sub+'</div>':'')
             + '</div></div>';
    }).join('');
}

// Draw clickable polyline
function drawLine(coords,color,label,distM,timeS){
    var ll=coords.map(function(c){return[c[1],c[0]];});
    L.polyline(ll,{color:'#fff',weight:11,opacity:.45}).addTo(map);
    var line=L.polyline(ll,{color:color,weight:6,opacity:.95}).addTo(map);
    line.bindTooltip(
        '<span style="font-family:Poppins,sans-serif;font-size:.7rem;font-weight:600;">'
        +label+' &bull; '+fd(distM)+' &bull; '+ft(timeS)+'</span>',
        {sticky:true}
    );
    line.on('click',function(e){
        L.popup({maxWidth:240})
         .setLatLng(e.latlng)
         .setContent(
             '<div style="font-family:Poppins,sans-serif;padding:7px 4px;min-width:210px;">'
            +'<div style="background:'+color+';color:#fff;border-radius:6px;padding:5px 11px;'
            +'font-weight:700;font-size:.8rem;margin-bottom:9px;">'+label+'</div>'
            +'<div style="display:flex;gap:12px;text-align:center;">'
            +'<div style="flex:1;"><div style="font-size:1.2rem;font-weight:700;">'+fd(distM)+'</div>'
            +'<div style="font-size:.6rem;color:#9ca3af;text-transform:uppercase;letter-spacing:1px;margin-top:1px;">Distance</div></div>'
            +'<div style="width:1px;background:#dde3ec;"></div>'
            +'<div style="flex:1;"><div style="font-size:1.2rem;font-weight:700;">'+ft(timeS)+'</div>'
            +'<div style="font-size:.6rem;color:#9ca3af;text-transform:uppercase;letter-spacing:1px;margin-top:1px;">Est. Time</div></div>'
            +'</div></div>'
         ).openOn(map);
    });
}

// Fetch OSRM route with steps
function fetchRoute(lat1,lon1,lat2,lon2,cb){
    fetch('https://router.project-osrm.org/route/v1/driving/'+lon1+','+lat1+';'+lon2+','+lat2
         +'?overview=full&geometries=geojson&steps=true')
    .then(function(r){return r.json();})
    .then(function(d){if(d.code==='Ok')cb(null,d.routes[0]);else cb('err');})
    .catch(function(e){cb(e);});
}

// Fallback dashed line
function fallback(lat1,lon1,lat2,lon2,color,label,dEl,tEl){
    var dist=map.distance([lat1,lon1],[lat2,lon2]);
    L.polyline([[lat1,lon1],[lat2,lon2]],{color:'#fff',weight:11,opacity:.35}).addTo(map);
    L.polyline([[lat1,lon1],[lat2,lon2]],{color:color,weight:5,opacity:.8,dashArray:'14,8'}).addTo(map);
    document.getElementById(dEl).textContent='~'+fd(dist);
    document.getElementById(tEl).textContent='Unavailable';
    return dist;
}

// State
var d1=0,t1=0,d2=0,t2=0,done1=false,done2=false;
function checkDone(){
    if(done1&&done2){
        document.getElementById('statTotal').textContent=fd(d1+d2);
        document.getElementById('statTime').textContent=ft(t1+t2);
        document.getElementById('loader').classList.add('hidden');
    }
}

// ── LEG 2: Donor → Orphanage (draw immediately) ──────────────
fetchRoute(DLAT,DLON,OLAT,OLON,function(err,route){
    if(!err){
        d2=route.distance; t2=route.duration;
        drawLine(route.geometry.coordinates,'#1a73e8','Leg 2: Donor → Orphanage',d2,t2);
        document.getElementById('leg2Dist').textContent=fd(d2);
        document.getElementById('leg2Time').textContent='Est. '+ft(t2);
        document.getElementById('hdr2').textContent=
            fd(d2)+' · '+ft(t2)+' · '+route.legs[0].steps.length+' turns';
        var allSteps=[];
        route.legs.forEach(function(l){ allSteps=allSteps.concat(l.steps||[]); });
        document.getElementById('steps2').innerHTML=buildStepHtml(allSteps,2);
    } else {
        d2=fallback(DLAT,DLON,OLAT,OLON,'#1a73e8','Leg 2: Donor → Orphanage','leg2Dist','leg2Time');
        t2=0;
        document.getElementById('hdr2').textContent='Route unavailable — straight line shown';
        document.getElementById('steps2').innerHTML=
            '<div class="no-steps"><i class="fas fa-exclamation-triangle"></i>Directions unavailable</div>';
    }
    done2=true; checkDone();
});

// ── LEG 1: Your location → Donor (after GPS) ─────────────────
var driverMk=null, leg1drawn=false;

function drawLeg1(lat,lon){
    if(leg1drawn) return; leg1drawn=true;
    fetchRoute(lat,lon,DLAT,DLON,function(err,route){
        if(!err){
            d1=route.distance; t1=route.duration;
            drawLine(route.geometry.coordinates,'#7b1fa2','Leg 1: You → Donor',d1,t1);
            document.getElementById('leg1Dist').textContent=fd(d1);
            document.getElementById('leg1Time').textContent='Est. '+ft(t1);
            document.getElementById('hdr1').textContent=
                fd(d1)+' · '+ft(t1)+' · '+route.legs[0].steps.length+' turns';
            var allSteps=[];
            route.legs.forEach(function(l){ allSteps=allSteps.concat(l.steps||[]); });
            document.getElementById('steps1').innerHTML=buildStepHtml(allSteps,1);
        } else {
            d1=fallback(lat,lon,DLAT,DLON,'#7b1fa2','Leg 1: You → Donor','leg1Dist','leg1Time');
            t1=0;
            document.getElementById('hdr1').textContent='Route unavailable — straight line shown';
            document.getElementById('steps1').innerHTML=
                '<div class="no-steps"><i class="fas fa-exclamation-triangle"></i>Directions unavailable</div>';
        }
        done1=true; checkDone();
    });
}

// ── GPS ───────────────────────────────────────────────────────
var pill=document.getElementById('gpsPill');
var gpsT=document.getElementById('gpsText');

if(navigator.geolocation){
    navigator.geolocation.watchPosition(
        function(pos){
            var lat=pos.coords.latitude, lon=pos.coords.longitude, acc=Math.round(pos.coords.accuracy);
            pill.style.display='flex';
            gpsT.textContent='GPS Active — Accuracy: '+acc+'m';
            if(driverMk){
                driverMk.setLatLng([lat,lon]);
            } else {
                driverMk=L.marker([lat,lon],{icon:pinDriver,zIndexOffset:1000}).addTo(map)
                    .bindPopup(
                        '<div style="font-family:Poppins,sans-serif;padding:4px 2px;">'
                       +'<div style="color:#7b1fa2;font-weight:700;font-size:.84rem;margin-bottom:3px;">&#128666; '+DRIVER+'</div>'
                       +'<div style="font-size:.72rem;color:#6b7280;">Current Location &bull; Accuracy: '+acc+'m</div></div>'
                    );
                map.fitBounds([[lat,lon],[DLAT,DLON],[OLAT,OLON]],{padding:[45,45]});
                drawLeg1(lat,lon);
            }
        },
        function(){
            pill.style.display='flex';
            pill.style.borderColor='#ef9a9a'; pill.style.color='#c62828';
            gpsT.textContent='GPS unavailable — showing fixed route only';
            document.getElementById('leg1Dist').textContent='GPS needed';
            document.getElementById('leg1Time').textContent='—';
            document.getElementById('hdr1').textContent='Enable GPS to see this leg';
            document.getElementById('steps1').innerHTML=
                '<div class="no-steps"><i class="fas fa-location-crosshairs"></i>'
               +'Enable location access<br>and reload the page.</div>';
            done1=true; d1=0; t1=0;
            map.fitBounds([[DLAT,DLON],[OLAT,OLON]],{padding:[60,60]});
            checkDone();
        },
        {enableHighAccuracy:true, maximumAge:4000, timeout:15000}
    );
} else {
    pill.style.display='flex';
    pill.style.borderColor='#ef9a9a'; pill.style.color='#c62828';
    gpsT.textContent='GPS not supported on this browser';
    document.getElementById('steps1').innerHTML=
        '<div class="no-steps"><i class="fas fa-ban"></i>GPS not available</div>';
    done1=true; checkDone();
}

setTimeout(function(){ document.getElementById('loader').classList.add('hidden'); }, 12000);
</script>
<% } %>
</body>
</html>
