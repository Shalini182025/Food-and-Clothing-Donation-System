<%@page import="Connection.DbConnection"%>
<%@page import="java.sql.*"%>
<%@page contentType="application/json"%>
<%
String reqId = request.getParameter("reqId");
DbConnection db = new DbConnection();
ResultSet rs = db.Select("SELECT delivery_lat, delivery_lan FROM allocate_deliveryclothes WHERE request_id='"+reqId+"'");
if(rs.next()){
    out.print("{\"delivery_lat\":\""+rs.getString("delivery_lat")+"\",\"delivery_lan\":\""+rs.getString("delivery_lan")+"\"}");
} else {
    out.print("{\"error\":\"not found\"}");
}
%>
