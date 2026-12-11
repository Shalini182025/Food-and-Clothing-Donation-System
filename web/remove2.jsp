<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="Connection.DbConnection"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Remove Account</title>
</head>
<body>
<%
    String cid = request.getParameter("id");  // Account ID (CA_Id)

    try {
        // Create DB object and get connection
        DbConnection db = new DbConnection();
        Connection con = db.getConnection();

        // Step 1: Delete the selected account
        String query = "DELETE FROM donor_account WHERE acc_id=?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, cid);
        int rows = ps.executeUpdate();

        if (rows > 0) {
            session.setAttribute("msg", "Account removed successfully!");
        } else {
            session.setAttribute("msg", "Account not found or could not be removed.");
        }

        response.sendRedirect("view_account.jsp");

        // Close resources
        ps.close();
        db.close();

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</body>
</html>
