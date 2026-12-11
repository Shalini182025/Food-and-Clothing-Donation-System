<%-- 
    Document   : default_1
    Created on : 16 Oct, 2025, 11:55:10 AM
    Author     : Admin
--%>

<!DOCTYPE html>
<html>
    <%@ page import="java.sql.*,Connection.DbConnection" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>   
<%@ page import="java.sql.*,Connection.DbConnection" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
        Integer orphan_id = (Integer) session.getAttribute("U_Id");
        String accid=request.getParameter("id");
        System.out.println("ophan_id = "+orphan_id);
        System.out.println(" accid = "+accid);
        
        try
        {
            
            DbConnection db=new DbConnection();
            Connection con = db.getConnection();
            String query="update orphanage_account set status='NO' where orphan_id=?";
            PreparedStatement ps=con.prepareStatement(query);
            ps.setInt(1,orphan_id );
            ps.executeUpdate();
            String query1="update orphanage_account set status='YES' WHERE orp_acc_id=?";
            PreparedStatement ps1=con.prepareStatement(query1);
            ps1.setString(1,accid);
            ps1.executeUpdate();
                
            session.setAttribute("msg", "Default account updated successfully!");
            response.sendRedirect("Orphan_View_Account.jsp");
            ps.close();
            ps1.close();
            db.close();
        }
        catch(Exception e)
                {
                    out.println("error"+e.getMessage());
                }
        %>
        
        
    </body>
</html>
