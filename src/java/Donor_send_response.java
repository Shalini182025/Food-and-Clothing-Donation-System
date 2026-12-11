import Connection.DbConnection;
    
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Donor_send_response")
public class Donor_send_response extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get session and donor info
        HttpSession session = request.getSession();
        
        // Get form parameters
        int requestId = Integer.parseInt(request.getParameter("request_id"));
        String donorName = request.getParameter("donor_name");
        String donorEmail = request.getParameter("donor_email");
        String donorContact = request.getParameter("donor_contact");

        // Orphanage request info (optional, in case you want to use it)
        int orphanId = Integer.parseInt(request.getParameter("orphan_id"));
        String orphanName = request.getParameter("orphan_name");
        String category = request.getParameter("category");
        String orphanEmail = request.getParameter("orphan_email");

        // Optional: You can also include a message/description from donor
        String responseDescription = "Items will be sent"; // or a textarea from form

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // Load MySQL driver
            Class.forName("com.mysql.jdbc.Driver");

            // Connect to database
            con = DbConnection.openConnection();

            // Insert into donor_responses table
            String sql = "INSERT INTO donor_responses (request_id, donor_name, donor_email, donor_contact, response_description) "
                    + "VALUES (?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setInt(1, requestId);
            ps.setString(2, donorName);
            ps.setString(3, donorEmail);
            ps.setString(4, donorContact);
            ps.setString(5, responseDescription);

            int i = ps.executeUpdate();
            if (i > 0) {
                // Optionally update request status to 'YES'
                ps = con.prepareStatement("UPDATE orphan_requests SET status='YES' WHERE request_id=?");
                ps.setInt(1, requestId);
                ps.executeUpdate();

                session.setAttribute("msg", "Response sent successfully!");
            } else {
                session.setAttribute("msg", "Failed to send response. Try again.");
            }

            response.sendRedirect("View_orphanage_req.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error: " + e.getMessage());
            response.sendRedirect("View_orphanage_req.jsp");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
