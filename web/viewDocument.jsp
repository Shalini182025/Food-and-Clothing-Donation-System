<%@ page import="java.sql.ResultSet" %>
<%@ page import="Connection.DbConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String id = request.getParameter("s_no");

    if (id == null || id.trim().equals("")) {
        out.println("<div class='alert alert-danger'>Invalid ID</div>");
        return;
    }

    try {
        DbConnection db = new DbConnection();
        String query = "SELECT * FROM register WHERE s_no='" + id + "'";
        ResultSet rs = db.Select(query);

        if (rs.next()) {
%>

<div class="text-center">
    <h5>User Name: <%= rs.getString("fname") %></h5>
    <hr>

    <img src="servlet_5.jsp?name=<%= rs.getInt("s_no") %>"
         class="img-fluid"
         style="max-height:400px; border:1px solid #ccc; padding:5px;">
</div>

<%
        } else {
            out.println("<div class='alert alert-warning'>No document found</div>");
        }

    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Server Error</div>");
        e.printStackTrace();
    }
%>
