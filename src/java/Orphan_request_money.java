import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import Connection.DbConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Orphan_request_money")
public class Orphan_request_money extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection details

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         HttpSession session = request.getSession();

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String orphanId = request.getParameter("Orphan_id");
        String orphanName = request.getParameter("Orphan_name");
        String orphanMail = request.getParameter("Orphan_mail");
        
        String amount = request.getParameter("Amount");
        String purpose = request.getParameter("Purpose");
        String description = request.getParameter("Description");
        String status="NO";
        
        
        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DbConnection.openConnection();

            // SQL Insert
            String sql = "INSERT INTO orphan_requests (Orphan_id, Orphan_name, Orphan_mail, Amount, Purpose, Description,status) "
                       + "VALUES (?, ?, ?, ?, ?, ?,?)";

            ps = con.prepareStatement(sql); 
            ps.setString(1, orphanId);
            ps.setString(2, orphanName);
            ps.setString(3, orphanMail);  
            ps.setString(4, amount);
            ps.setString(5, purpose);
            ps.setString(6, description);
            ps.setString(7, status);
            

            int rows = ps.executeUpdate();

            if (rows > 0) {
                session.setAttribute("msg", "Request Sent successfully!");
                response.sendRedirect("Request_Money.jsp");
            } else {
                session.setAttribute("msg", "Request Failed!");
                response.sendRedirect("Request_Money.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
