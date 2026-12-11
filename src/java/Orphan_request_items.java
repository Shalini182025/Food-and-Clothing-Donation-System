import Connection.DbConnection;


import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Orphan_request_items")
public class Orphan_request_items extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer orphan_id = (Integer) session.getAttribute("U_Id");
        String orphan_name = (String) session.getAttribute("User");

        String orphan_mail = request.getParameter("Orphan_mail");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String targetAudience = request.getParameter("target_audience");
        String urgency = request.getParameter("urgency");
        String address = request.getParameter("address");
        String lat = request.getParameter("lat");
        String lon = request.getParameter("long"); // renamed to avoid conflict
        String contact = request.getParameter("contact_number");
        String status="NO"; 
        String req_payment=request.getParameter("requested_amount");
        
            String pay_note=request.getParameter("payment_note");
        Connection con = null;
        PreparedStatement ps = null;
        String status1="NO";

        try {
            // Load MySQL driver
            Class.forName("com.mysql.jdbc.Driver");

            // Connect to database
            con = DbConnection.openConnection();

            String sql = "INSERT INTO orphan_requests "
                       + "(orphan_id, orphan_name, orphan_email, category, item_description, target_audience, "
                       + "urgency_level, address, latitude, longitude, contact_number,status,requested_amount,payment_note,payement_status) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?,?,?,?)";

            ps = con.prepareStatement(sql);
            ps.setInt(1, orphan_id);
            ps.setString(2, orphan_name);
            ps.setString(3, orphan_mail);
            ps.setString(4, category);
            ps.setString(5, description);
            ps.setString(6, targetAudience);
            ps.setString(7, urgency);
            ps.setString(8, address);
            ps.setString(9, lat);
            ps.setString(10, lon);
            ps.setString(11, contact);
            ps.setString(12,status);
            ps.setString(13,req_payment);
            ps.setString(14,pay_note);
             ps.setString(15,status1);
            

            int i = ps.executeUpdate();
            if (i > 0) {
                session.setAttribute("msg", "Request submitted successfully!");
            } else {
                session.setAttribute("msg", "Failed to submit request. Try again.");
            }

            response.sendRedirect("orphan_request.jsp");

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            session.setAttribute("msg", "Database Error: " + e.getMessage());
            response.sendRedirect("error.jsp");
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
