import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Donor_send_payment")
public class Donor_send_payment extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession();
        PrintWriter out = res.getWriter();

        // Read parameters safely
        String accId = request.getParameter("acc_id");
        String pin = request.getParameter("pin");
        String donor_mail = request.getParameter("donor_email");
        String donor_id = request.getParameter("donor_id");
        String orphanIdStr = request.getParameter("orphan_id");
        String amountReqStr = request.getParameter("amount");
        String requestIdStr = request.getParameter("request_id");
        String donor_name=request.getParameter("donor_name");

        if (accId == null || pin == null || 
            orphanIdStr == null || amountReqStr == null || requestIdStr == null ||
            accId.isEmpty() || pin.isEmpty() || 
            orphanIdStr.isEmpty() || amountReqStr.isEmpty() || requestIdStr.isEmpty()) {

            session.setAttribute("msg", "⚠️ Missing required parameters!");
            res.sendRedirect("View_orphanage_req.jsp");
            return;
        }

        try {
            double amountReq = Double.parseDouble(amountReqStr);
            int requestId = Integer.parseInt(requestIdStr);

            DbConnection db = new DbConnection();

            // Fetch donor account securely
            try (ResultSet donorAcc = db.Select("SELECT * FROM donor_account WHERE acc_id ='"+accId+"'")) {

                if (!donorAcc.next()) {
                    session.setAttribute("msg", "⚠️ Donor account not found!");
                    res.sendRedirect("View_orphanage_req.jsp");
                    return;
                }

                double donorBalance = donorAcc.getDouble("Amount");
                String donorPin = donorAcc.getString("Pin");

                if (!donorPin.equals(pin)) {
                    session.setAttribute("msg", "❌ Incorrect PIN!");
                    res.sendRedirect("View_orphanage_req.jsp");
                    return;
                }

                if (donorBalance < amountReq) {
                    session.setAttribute("msg", "❌ Insufficient balance!");
                    res.sendRedirect("View_orphanage_req.jsp");
                    return;
                }

                // Deduct from donor
                double newDonorBal = donorBalance - amountReq;
                db.Update("UPDATE donor_account SET Amount = '"+ newDonorBal+"' WHERE acc_id ='"+accId+"'");

                // Credit to orphan account and log transaction
                try (ResultSet orphanAcc = db.Select("SELECT * FROM orphanage_account WHERE orphan_id ='"+ orphanIdStr+"' and status='YES'")) {
                    if (!orphanAcc.next()) {
                        session.setAttribute("msg", "⚠️ Orphan account not found!");
                        res.sendRedirect("View_orphanage_req.jsp");
                        return;
                    }

                    double orphanBalance = orphanAcc.getDouble("Amount");
                    String orphanName = orphanAcc.getString("orphan_name");
                    String orphanEmail = orphanAcc.getString("orphan_email");

                    double newOrphanBal = orphanBalance + amountReq;
                    db.Update("UPDATE orphanage_account SET Amount ='"+newOrphanBal+"' WHERE orphan_id ='"+orphanIdStr+"'");

                    // INSERT transaction into donor_transactions table
                    String insertTrans = "INSERT INTO donor_transactions(donor_id, donor_name, donor_email, orphan_id, orphan_name, orphan_email, request_id, amount) " +
                                         "VALUES ('"+donor_id+"','"+donor_name+"','"+donor_mail+"','"+orphanIdStr+"','"+orphanName+"','"+orphanEmail+"','"+requestId+"','"+amountReq+"')";
                    db.Update(insertTrans);
                }

                // Update request status
                db.Update("UPDATE orphan_requests SET payement_status = 'Completed' WHERE request_id ='"+requestId+"'");

                session.setAttribute("msg", "Payment of " + amountReq + " sent successfully!");
                res.sendRedirect("View_orphanage_req.jsp");

            } catch (SQLException sqle) {
                sqle.printStackTrace();
                session.setAttribute("msg", "⚠️ Database error: " + sqle.getMessage());
                res.sendRedirect("View_orphanage_req.jsp");
            }

        } catch (NumberFormatException nfe) {
            session.setAttribute("msg", "⚠️ Invalid number format for amount or IDs!");
            res.sendRedirect("View_orphanage_req.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "⚠️ Error: " + e.getMessage());
            res.sendRedirect("View_orphanage_req.jsp");
        }
    }
}
    