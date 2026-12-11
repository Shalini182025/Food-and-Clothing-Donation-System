import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ShownQrcode")
public class ShownQrcode extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String requestId = request.getParameter("reqId");
        String source = request.getParameter("source"); // CLOTH, FOOD, HOTEL
        String volunteerIp = request.getRemoteAddr();

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        printHeader(out, source);

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DbConnection.openConnection();

            PreparedStatement ps = null;
            ResultSet rs = null;

            if ("CLOTH".equals(source)) {
                ps = con.prepareStatement("SELECT * FROM user_req_clothes WHERE CONCAT('CLOTH-',URC)=?");
                ps.setString(1, requestId);
                rs = ps.executeQuery();

                if (rs.next()) {
                    String orphanName = rs.getString("Orph_Name");
                    String donorName = rs.getString("D_Name");
                    String donorContact = rs.getString("Orph_Number");
                    String donorMail = rs.getString("donor_mail");
                    String item = rs.getString("Clothe_Type") + " (" + rs.getString("Gender") + ")";
                    String status = rs.getString("delivery_status");

                    printCard(out, requestId, source, status, volunteerIp,
                        new String[][]{
                            {"ðŸ ", "Orphanage", orphanName},
                            {"ðŸ‘¤", "Donor Name", donorName},
                            {"ðŸ“ž", "Contact", donorContact},
                            {"âœ‰ï¸", "Email", donorMail},
                            {"ðŸ‘•", "Item", item}
                        });
                } else {
                    printNotFound(out);
                }

            } else if ("FOOD".equals(source)) {
                ps = con.prepareStatement("SELECT * FROM user_reqorphnage WHERE CONCAT('FOOD-',SID)=?");
                ps.setString(1, requestId);
                rs = ps.executeQuery();

                if (rs.next()) {
                    String orphanName = rs.getString("f_name");
                    String contact = rs.getString("number");
                    String mail = rs.getString("Mailid");
                    String item = rs.getString("fitem");
                    String status = rs.getString("delivery_status");

                    printCard(out, requestId, source, status, volunteerIp,
                        new String[][]{
                            {"ðŸ ", "Orphanage", orphanName},
                            {"ðŸ“ž", "Contact", contact},
                            {"âœ‰ï¸", "Email", mail},
                            {"ðŸ±", "Food Item", item}
                        });
                } else {
                    printNotFound(out);
                }

            } else if ("HOTEL".equals(source)) {
                ps = con.prepareStatement("SELECT * FROM hotel_reqorphnage WHERE CONCAT('HOTEL-',UID)=?");
                ps.setString(1, requestId);
                rs = ps.executeQuery();

                if (rs.next()) {
                    String hotelName = rs.getString("h_name");
                    String contact = rs.getString("number");
                    String mail = rs.getString("Mailid");
                    String item = rs.getString("fitem");
                    String status = rs.getString("delivery_status");

                    printCard(out, requestId, source, status, volunteerIp,
                        new String[][]{
                            {"ðŸ¨", "Hotel Name", hotelName},
                            {"ðŸ“ž", "Contact", contact},
                            {"âœ‰ï¸", "Email", mail},
                            {"ðŸ½ï¸", "Food Item", item}
                        });
                } else {
                    printNotFound(out);
                }

            } else {
                printNotFound(out);
            }

            if (rs != null) rs.close();
            if (ps != null) ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<div class='error-box'>âš ï¸ Error: " + e.getMessage() + "</div>");
        }

        printFooter(out);
    }

    private void printHeader(PrintWriter out, String source) {
        String emoji = "CLOTH".equals(source) ? "ðŸ‘•" : "HOTEL".equals(source) ? "ðŸ¨" : "ðŸ±";
        String label = "CLOTH".equals(source) ? "Clothing Donation" : "HOTEL".equals(source) ? "Hotel Food Donation" : "Food Donation";

        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'><head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0, maximum-scale=1.0'>");
        out.println("<title>Delivery Verification</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("*{margin:0;padding:0;box-sizing:border-box;}");
        out.println("body{font-family:'Nunito',sans-serif;background:linear-gradient(135deg,#1a1a2e 0%,#16213e 50%,#0f3460 100%);min-height:100vh;display:flex;flex-direction:column;align-items:center;padding:20px 16px 40px;}");
        out.println(".top-bar{width:100%;max-width:460px;display:flex;align-items:center;gap:10px;margin-bottom:24px;}");
        out.println(".top-bar .back-icon{width:40px;height:40px;border-radius:12px;background:rgba(255,255,255,0.1);display:flex;align-items:center;justify-content:center;font-size:18px;cursor:pointer;border:none;color:white;}");
        out.println(".top-bar .title{font-size:18px;font-weight:800;color:white;letter-spacing:0.3px;}");
        out.println(".badge{background:rgba(255,255,255,0.15);color:white;font-size:12px;font-weight:700;padding:4px 10px;border-radius:20px;letter-spacing:1px;text-transform:uppercase;margin-left:auto;}");
        out.println(".card{background:white;border-radius:24px;width:100%;max-width:460px;overflow:hidden;box-shadow:0 20px 60px rgba(0,0,0,0.4);}");
        out.println(".card-hero{background:linear-gradient(135deg,#f093fb,#f5576c);padding:28px 24px 32px;position:relative;overflow:hidden;}");
        out.println(".card-hero::before{content:'';position:absolute;top:-30px;right:-30px;width:120px;height:120px;border-radius:50%;background:rgba(255,255,255,0.15);}");
        out.println(".card-hero::after{content:'';position:absolute;bottom:-20px;left:-10px;width:80px;height:80px;border-radius:50%;background:rgba(255,255,255,0.1);}");
        out.println(".hero-emoji{font-size:40px;margin-bottom:8px;display:block;}");
        out.println(".hero-label{color:rgba(255,255,255,0.85);font-size:13px;font-weight:700;letter-spacing:1.5px;text-transform:uppercase;}");
        out.println(".hero-title{color:white;font-size:22px;font-weight:800;margin-top:4px;}");
        out.println(".req-id{display:inline-block;background:rgba(255,255,255,0.2);color:white;font-size:12px;font-weight:700;padding:5px 12px;border-radius:20px;margin-top:10px;letter-spacing:0.5px;}");
        out.println(".card-body{padding:24px;}");
        out.println(".info-row{display:flex;align-items:flex-start;gap:14px;padding:14px 0;border-bottom:1px solid #f0f0f5;}");
        out.println(".info-row:last-of-type{border-bottom:none;}");
        out.println(".info-icon{width:40px;height:40px;border-radius:12px;background:#f5f6ff;display:flex;align-items:center;justify-content:center;font-size:18px;flex-shrink:0;}");
        out.println(".info-text .label{font-size:11px;font-weight:700;color:#aaa;text-transform:uppercase;letter-spacing:0.8px;}");
        out.println(".info-text .value{font-size:15px;font-weight:700;color:#1a1a2e;margin-top:2px;word-break:break-all;}");
        out.println(".status-bar{margin:0 24px 24px;padding:14px 18px;border-radius:16px;display:flex;align-items:center;gap:12px;}");
        out.println(".status-bar.pending{background:#fff8e1;}");
        out.println(".status-bar.delivered{background:#e8f5e9;}");
        out.println(".status-dot{width:10px;height:10px;border-radius:50%;flex-shrink:0;}");
        out.println(".status-bar.pending .status-dot{background:#f59e0b;box-shadow:0 0 0 3px rgba(245,158,11,0.2);}");
        out.println(".status-bar.delivered .status-dot{background:#22c55e;box-shadow:0 0 0 3px rgba(34,197,94,0.2);}");
        out.println(".status-text{font-size:14px;font-weight:700;}");
        out.println(".status-bar.pending .status-text{color:#b45309;}");
        out.println(".status-bar.delivered .status-text{color:#15803d;}");
        out.println(".btn-group{padding:0 24px 24px;display:flex;flex-direction:column;gap:12px;}");
        out.println(".btn-accept{width:100%;padding:16px;border:none;border-radius:16px;font-family:'Nunito',sans-serif;font-size:16px;font-weight:800;cursor:pointer;letter-spacing:0.3px;transition:all 0.2s;}");
        out.println(".btn-accept.yes{background:linear-gradient(135deg,#22c55e,#16a34a);color:white;box-shadow:0 8px 20px rgba(34,197,94,0.35);}");
        out.println(".btn-accept.yes:active{transform:scale(0.97);}");
        out.println(".btn-accept.no{background:#f8fafc;color:#64748b;border:2px solid #e2e8f0;}");
        out.println(".delivered-badge{margin:0 24px 24px;padding:16px;background:linear-gradient(135deg,#e8f5e9,#f0fdf4);border:2px solid #bbf7d0;border-radius:16px;text-align:center;}");
        out.println(".delivered-badge .icon{font-size:30px;}");
        out.println(".delivered-badge .text{font-size:16px;font-weight:800;color:#15803d;margin-top:4px;}");
        out.println(".delivered-badge .sub{font-size:13px;color:#4ade80;margin-top:2px;}");
        out.println(".not-found{background:white;border-radius:24px;width:100%;max-width:460px;padding:48px 24px;text-align:center;box-shadow:0 20px 60px rgba(0,0,0,0.4);}");
        out.println(".not-found .icon{font-size:50px;}");
        out.println(".not-found .msg{font-size:18px;font-weight:800;color:#1a1a2e;margin-top:16px;}");
        out.println(".not-found .sub{font-size:14px;color:#94a3b8;margin-top:8px;}");
        out.println(".error-box{background:#fff5f5;border:1px solid #fecaca;color:#dc2626;padding:16px 20px;border-radius:16px;font-size:14px;font-weight:600;width:100%;max-width:460px;margin-top:16px;}");
        out.println("</style>");
        out.println("</head><body>");
        out.println("<div class='top-bar'>");
        out.println("<div class='title'>Delivery Verification</div>");
        out.println("<span class='badge'>" + emoji + " " + label + "</span>");
        out.println("</div>");
    }

    private void printCard(PrintWriter out, String requestId, String source,
                           String status, String volunteerIp, String[][] fields) throws IOException {

        boolean isDelivered = "Delivered".equalsIgnoreCase(status);
        String heroColor = "CLOTH".equals(source)
            ? "background:linear-gradient(135deg,#a18cd1,#fbc2eb);"
            : "HOTEL".equals(source)
            ? "background:linear-gradient(135deg,#f7971e,#ffd200);"
            : "background:linear-gradient(135deg,#43e97b,#38f9d7);";

        out.println("<div class='card'>");
        out.println("<div class='card-hero' style='" + heroColor + "'>");
        out.println("<span class='hero-emoji'>" + fields[0][0] + "</span>");
        out.println("<div class='hero-label'>Donation Request</div>");
        out.println("<div class='hero-title'>" + escapeHtml(fields[0][2]) + "</div>");
        out.println("<span class='req-id'>ðŸ”– " + escapeHtml(requestId) + "</span>");
        out.println("</div>");

        // Status bar
        String statusClass = isDelivered ? "delivered" : "pending";
        String statusLabel = isDelivered ? "âœ… Already Delivered" : "â³ Pending Delivery";
        out.println("<div class='status-bar " + statusClass + "'>");
        out.println("<div class='status-dot'></div>");
        out.println("<div class='status-text'>" + statusLabel + "</div>");
        out.println("</div>");

        // Info rows (skip first since it's in hero)
        out.println("<div class='card-body'>");
        for (int i = 1; i < fields.length; i++) {
            out.println("<div class='info-row'>");
            out.println("<div class='info-icon'>" + fields[i][0] + "</div>");
            out.println("<div class='info-text'>");
            out.println("<div class='label'>" + escapeHtml(fields[i][1]) + "</div>");
            out.println("<div class='value'>" + escapeHtml(fields[i][2]) + "</div>");
            out.println("</div></div>");
        }
        out.println("</div>");

        if (isDelivered) {
            out.println("<div class='delivered-badge'>");
            out.println("<div class='icon'>ðŸŽ‰</div>");
            out.println("<div class='text'>Delivery Completed</div>");
            out.println("<div class='sub'>This order has already been delivered</div>");
            out.println("</div>");
        } else {
            out.println("<div class='btn-group'>");
            // Accept button
            out.println("<form method='post' action='AcceptProductServlet' style='margin:0;'>");
            out.println("<input type='hidden' name='requestId' value='" + escapeHtml(requestId) + "'>");
            out.println("<input type='hidden' name='source' value='" + escapeHtml(source) + "'>");
            out.println("<input type='hidden' name='volunteerIp' value='" + escapeHtml(volunteerIp) + "'>");
            out.println("<input type='hidden' name='action' value='accept'>");
            out.println("<button type='submit' class='btn-accept yes'>âœ… Mark as Delivered</button>");
            out.println("</form>");
            // Not Accepted button
            out.println("<form method='post' action='AcceptProductServlet' style='margin:0;'>");
            out.println("<input type='hidden' name='requestId' value='" + escapeHtml(requestId) + "'>");
            out.println("<input type='hidden' name='source' value='" + escapeHtml(source) + "'>");
            out.println("<input type='hidden' name='volunteerIp' value='" + escapeHtml(volunteerIp) + "'>");
            out.println("<input type='hidden' name='action' value='reject'>");
           
            out.println("</form>");
            out.println("</div>");
        }

        out.println("</div>"); // end card
    }

    private void printNotFound(PrintWriter out) {
        out.println("<div class='not-found'>");
        out.println("<div class='icon'>ðŸ”</div>");
        out.println("<div class='msg'>Request Not Found</div>");
        out.println("<div class='sub'>No record matches this QR code. Please try again.</div>");
        out.println("</div>");
    }

    private void printFooter(PrintWriter out) {
        out.println("</body></html>");
    }

    private String escapeHtml(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
}