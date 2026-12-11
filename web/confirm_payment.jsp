<%@ page import="java.sql.*,Connection.DbConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Confirm Payment</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body class="container mt-5">
   <%
    DbConnection db = new DbConnection();
    Integer donor_id = (Integer) session.getAttribute("U_Id");
    String donor_name = (String) session.getAttribute("User");

    String C_name = "";
    String C_number = "";

    // Correct column names
    ResultSet rs = db.Select("SELECT * FROM donor_account WHERE donor_id='" + donor_id + "'");
    if (rs.next()) {
       C_name = rs.getString("Cardholder_Name"); // make sure exact spelling in DB
       C_number = rs.getString("Card_Number");   // exact spelling in DB
    }
%>
    

<%
    int requestId = Integer.parseInt(request.getParameter("request_id"));
    int orphanId = Integer.parseInt(request.getParameter("orphan_id"));
    String orphanName = request.getParameter("orphan_name");
    String orphanMail = request.getParameter("orphan_mail");
    double amount = Double.parseDouble(request.getParameter("amount"));

    // Donor session details
    Integer donorId = (Integer) session.getAttribute("U_Id");
    String donorName = (String) session.getAttribute("User");
    String donorEmail = (String) session.getAttribute("User_email");
%>

<h2 class="mb-4">Confirm Payment</h2>

<div class="card p-4">
    <h5>Request ID: <%=requestId%></h5>
    <h5>Orphanage: <%=orphanName%> ( <%=orphanMail%> )</h5>
    <h5>Requested Amount: <%=amount%></h5>
    <h5>Cardholder Name:<%=C_name%></h5>
    <h5>Card Number:<%=C_number%></h5>
    <hr>
    <h5>Donor: <%=donorName%> ( <%=donorEmail%> )</h5>
</div>

<form action="ProcessPayment" method="post" class="mt-4">
    <input type="hidden" name="request_id" value="<%=requestId%>">
    <input type="hidden" name="orphan_id" value="<%=orphanId%>">
    <input type="hidden" name="orphan_name" value="<%=orphanName%>">
    <input type="hidden" name="orphan_mail" value="<%=orphanMail%>">
    <input type="hidden" name="amount" value="<%=amount%>">

    <div class="form-group">
        <label>Enter Your PIN</label>
        <input type="password" name="pin" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-primary">Confirm & Pay</button>
</form>

</body>
</html>
