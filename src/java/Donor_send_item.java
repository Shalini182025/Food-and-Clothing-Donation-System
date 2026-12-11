import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
@WebServlet("/Donor_send_item")
public class Donor_send_item extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();

        try {
            // ✅ Read parameters from form
            String requestId = request.getParameter("request_id");
            String orphanId = request.getParameter("orphan_id");
            String orphanEmail = request.getParameter("orphan_email");
            String donorName = request.getParameter("donor_name");
            String donorEmail = request.getParameter("donor_email");
            String itemSent = request.getParameter("item_sent");
            String itemDesc = request.getParameter("item_desc");
            String targetAudience = request.getParameter("target_audience");
            String urgencyLevel = request.getParameter("urgency_level");

            // ✅ Check for missing fields
            if (requestId == null || orphanId == null || orphanEmail == null ||
                donorName == null || donorEmail == null || itemSent == null ||
                itemDesc == null || targetAudience == null || urgencyLevel == null ||
                requestId.isEmpty() || orphanId.isEmpty() || orphanEmail.isEmpty() ||
                donorName.isEmpty() || donorEmail.isEmpty() || itemSent.isEmpty() ||
                itemDesc.isEmpty() || targetAudience.isEmpty() || urgencyLevel.isEmpty()) {

                session.setAttribute("msg", "⚠️ Missing required fields!");
                response.sendRedirect("View_orphanage_req.jsp");
                return;
            }

            // ✅ Connect to DB and insert record
            DbConnection db = new DbConnection();
            Connection con = db.getConnection();

            String query = "INSERT INTO donor_item_donations " +
                           "(request_id, orphan_id, orphan_email, donor_name, donor_email, item_sent, item_description, target_audience, urgency_level) " +
                           "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, Integer.parseInt(requestId));
            ps.setInt(2, Integer.parseInt(orphanId));
            ps.setString(3, orphanEmail);
            ps.setString(4, donorName);
            ps.setString(5, donorEmail);
            ps.setString(6, itemSent);
            ps.setString(7, itemDesc);
            ps.setString(8, targetAudience);
            ps.setString(9, urgencyLevel);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                // ✅ Optionally update orphan request status
                PreparedStatement ps2 = con.prepareStatement("UPDATE orphan_requests SET status='Completed' WHERE request_id=?");
                ps2.setInt(1, Integer.parseInt(requestId));
                ps2.executeUpdate();

                session.setAttribute("msg", "Item details sent successfully!");
            } else {
                session.setAttribute("msg", "⚠️ Failed to record donation. Try again!");
            }

            response.sendRedirect("View_orphanage_req.jsp");

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "⚠️ Error: " + e.getMessage());
            response.sendRedirect("View_orphanage_req.jsp");
        }
    }
}
