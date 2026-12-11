import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import Connection.DbConnection;

@WebServlet("/ProcessPayment")
public class ProcessPayment extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        PrintWriter out = response.getWriter();

        try {
            int requestId = Integer.parseInt(request.getParameter("request_id"));
            int orphanId = Integer.parseInt(request.getParameter("orphan_id"));
            String orphanName = request.getParameter("orphan_name");
            String orphanMail = request.getParameter("orphan_mail");
            double amount = Double.parseDouble(request.getParameter("amount"));
            String enteredPin = request.getParameter("pin");

            // Donor from session
            int donorId = (Integer) session.getAttribute("U_Id");
            String donorName = (String) session.getAttribute("User");
            String donorEmail = (String) session.getAttribute("User_email");

           Class.forName("com.mysql.jdbc.Driver");

            // Connect to DB
            Connection con = DbConnection.openConnection();

            con.setAutoCommit(false);

            // âœ… Verify PIN and sufficient balance
            PreparedStatement psCheck = con.prepareStatement(
                "SELECT Amount FROM donor_account WHERE donor_id=? AND Pin=? AND Amount >= ?");
            psCheck.setInt(1, donorId);
            psCheck.setString(2, enteredPin);
            psCheck.setDouble(3, amount);
            ResultSet rs = psCheck.executeQuery();

            if (!rs.next()) {
                session.setAttribute("msg", "Invalid PIN or Insufficient Balance!");
                response.sendRedirect("view_orphan_requests.jsp");
                return;
            }

            // 1. Deduct donor balance
            PreparedStatement ps1 = con.prepareStatement(
                "UPDATE donor_account SET Amount = Amount - ? WHERE donor_id=?");
            ps1.setDouble(1, amount);
            ps1.setInt(2, donorId);
            ps1.executeUpdate();

            // 2. Add orphanage balance
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE orphanage_account SET Amount = Amount + ? WHERE orphan_id=?");
            ps2.setDouble(1, amount);
            ps2.setInt(2, orphanId);
            ps2.executeUpdate();

            // 3. Record transaction
            PreparedStatement ps3 = con.prepareStatement(
                "INSERT INTO donation_payments (donor_id, donor_name, donor_email, orphan_id, orphan_name, request_id, amount) VALUES (?, ?, ?, ?, ?, ?, ?)");
            ps3.setInt(1, donorId);
            ps3.setString(2, donorName);
            ps3.setString(3, donorEmail);
            ps3.setInt(4, orphanId);
            ps3.setString(5, orphanName);
            ps3.setInt(6, requestId);
            ps3.setDouble(7, amount);
            ps3.executeUpdate();

            con.commit();
            con.close();

            session.setAttribute("msg", "âœ… Payment Successful! Amount Transferred.");
            response.sendRedirect("view_orphan_requests.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "âŒ Payment Failed: " + e.getMessage());
            response.sendRedirect("view_orphan_requests.jsp");
        }
    }
}
