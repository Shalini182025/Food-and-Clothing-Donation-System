<%@ page import="java.sql.ResultSet" %>
<%@ page import="Connection.DbConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String id = request.getParameter("id");

    if (id == null || id.trim().equals("")) {
        out.println("<div class='alert alert-danger'>Invalid Request</div>");
        return;
    }

    try {
        DbConnection db = new DbConnection();
        String query = "SELECT * FROM hotel_reg WHERE ID='" + id + "'";
        ResultSet rs = db.Select(query);

        if (rs.next()) {
%>

<div class="container-fluid">

    <div class="row">
        <div class="col-md-6">
            <h5>Hotel Name:</h5>
            <p><%= rs.getString("hname") %></p>
        </div>

        <div class="col-md-6">
            <h5>Email:</h5>
            <p><%= rs.getString("Mailid") %></p>
        </div>
    </div>

    <hr>

    <h5>Uploaded Document:</h5>
    <img src="servlet_9.jsp?name=<%= rs.getInt("ID") %>"
         class="img-fluid"
         style="max-height:400px; border:1px solid #ddd; padding:5px;">

</div>

<%
        } else {
            out.println("<div class='alert alert-warning'>No document found for this Hotel.</div>");
        }

    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Error loading document.</div>");
        e.printStackTrace();
    }
%>
