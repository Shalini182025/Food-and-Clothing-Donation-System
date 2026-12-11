import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import Connection.DbConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AcceptProductServlet")
public class AcceptProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String requestId = request.getParameter("requestId");
        String source = request.getParameter("source"); // CLOTH, FOOD, HOTEL
        String volunteerIp = request.getParameter("volunteerIp");
        String action = request.getParameter("action"); // accept or reject

        boolean isAccepted = "accept".equalsIgnoreCase(action);

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // If volunteer clicked "Not Delivered", no DB update needed
        if (!isAccepted) {
            printPage(out, false, false, requestId, source);
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DbConnection.openConnection();

            String updateQuery = "";
            if ("CLOTH".equals(source)) {
                updateQuery = "UPDATE user_req_clothes SET delivery_status='Delivered' WHERE CONCAT('CLOTH-',URC)=?";
            } else if ("FOOD".equals(source)) {
                updateQuery = "UPDATE user_reqorphnage SET delivery_status='Delivered' WHERE CONCAT('FOOD-',SID)=?";
            } else if ("HOTEL".equals(source)) {
                updateQuery = "UPDATE hotel_reqorphnage SET delivery_status='Delivered' WHERE CONCAT('HOTEL-',UID)=?";
            }

            ps = con.prepareStatement(updateQuery);
            ps.setString(1, requestId);

            int rows = ps.executeUpdate();
            printPage(out, true, rows > 0, requestId, source);

        } catch (Exception e) {
            e.printStackTrace();
            printErrorPage(out, e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    }

    private void printPage(PrintWriter out, boolean isAccepted, boolean success, String requestId, String source) {
        String emoji, title, subtitle, bgGradient, iconBg, btnColor;

        if (!isAccepted) {
            // Not delivered scenario
            emoji = "↩️";
            title = "Not Delivered";
            subtitle = "The delivery was marked as not completed. Please follow up.";
            bgGradient = "linear-gradient(135deg,#f7971e,#ffd200)";
            iconBg = "#fff8e1";
            btnColor = "linear-gradient(135deg,#f7971e,#f59e0b)";
        } else if (success) {
            // Successfully marked delivered
            emoji = "🎉";
            title = "Delivered Successfully!";
            subtitle = "The request has been marked as delivered. Great work, volunteer!";
            bgGradient = "linear-gradient(135deg,#43e97b,#38f9d7)";
            iconBg = "#e8f5e9";
            btnColor = "linear-gradient(135deg,#22c55e,#16a34a)";
        } else {
            // DB update failed
            emoji = "⚠️";
            title = "Update Failed";
            subtitle = "Could not update the request. Please try scanning again.";
            bgGradient = "linear-gradient(135deg,#f093fb,#f5576c)";
            iconBg = "#fff5f5";
            btnColor = "linear-gradient(135deg,#ef4444,#dc2626)";
        }

        String sourceEmoji = "CLOTH".equals(source) ? "👕" : "HOTEL".equals(source) ? "🏨" : "🍱";
        String sourceLabel = "CLOTH".equals(source) ? "Clothing" : "HOTEL".equals(source) ? "Hotel Food" : "Food";

        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'><head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0, maximum-scale=1.0'>");
        out.println("<title>Delivery Status</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("*{margin:0;padding:0;box-sizing:border-box;}");
        out.println("body{font-family:'Nunito',sans-serif;background:linear-gradient(135deg,#1a1a2e 0%,#16213e 50%,#0f3460 100%);min-height:100vh;display:flex;flex-direction:column;align-items:center;justify-content:center;padding:24px 16px;}");
        out.println(".card{background:white;border-radius:28px;width:100%;max-width:420px;overflow:hidden;box-shadow:0 24px 64px rgba(0,0,0,0.45);}");
        out.println(".hero{padding:40px 24px 36px;text-align:center;position:relative;overflow:hidden;background:" + bgGradient + ";}");
        out.println(".hero::before{content:'';position:absolute;top:-40px;right:-40px;width:140px;height:140px;border-radius:50%;background:rgba(255,255,255,0.15);}");
        out.println(".hero::after{content:'';position:absolute;bottom:-30px;left:-20px;width:100px;height:100px;border-radius:50%;background:rgba(255,255,255,0.1);}");
        out.println(".hero-emoji{font-size:56px;display:block;margin-bottom:14px;position:relative;z-index:1;animation:pop 0.5s cubic-bezier(0.36,0.07,0.19,0.97) both;}");
        out.println("@keyframes pop{0%{transform:scale(0.5);opacity:0;}80%{transform:scale(1.15);}100%{transform:scale(1);opacity:1;}}");
        out.println(".hero-title{font-size:24px;font-weight:800;color:white;position:relative;z-index:1;}");
        out.println(".hero-sub{font-size:14px;color:rgba(255,255,255,0.85);margin-top:8px;line-height:1.5;position:relative;z-index:1;}");
        out.println(".card-body{padding:28px 24px;}");
        out.println(".info-pill{display:flex;align-items:center;gap:10px;background:#f8fafc;border-radius:14px;padding:14px 16px;margin-bottom:12px;}");
        out.println(".pill-icon{font-size:20px;}");
        out.println(".pill-label{font-size:11px;font-weight:700;color:#94a3b8;text-transform:uppercase;letter-spacing:0.8px;}");
        out.println(".pill-value{font-size:15px;font-weight:800;color:#1a1a2e;margin-top:1px;}");
        out.println(".divider{height:1px;background:#f1f5f9;margin:20px 0;}");
        out.println(".btn-back{display:block;width:100%;padding:16px;border:none;border-radius:16px;font-family:'Nunito',sans-serif;font-size:16px;font-weight:800;color:white;text-align:center;text-decoration:none;cursor:pointer;background:" + btnColor + ";box-shadow:0 8px 20px rgba(0,0,0,0.15);transition:transform 0.15s;}");
        out.println(".btn-back:active{transform:scale(0.97);}");
        out.println(".btn-secondary{display:block;width:100%;padding:14px;border:2px solid #e2e8f0;border-radius:16px;font-family:'Nunito',sans-serif;font-size:15px;font-weight:700;color:#64748b;text-align:center;text-decoration:none;cursor:pointer;background:white;margin-top:10px;}");
        out.println(".footer-note{margin-top:24px;font-size:12px;color:rgba(255,255,255,0.4);text-align:center;}");
        out.println("</style>");
        out.println("</head><body>");

        out.println("<div class='card'>");

        // Hero
        out.println("<div class='hero'>");
        out.println("<span class='hero-emoji'>" + emoji + "</span>");
        out.println("<div class='hero-title'>" + title + "</div>");
        out.println("<div class='hero-sub'>" + subtitle + "</div>");
        out.println("</div>");

        // Body
        out.println("<div class='card-body'>");

        // Request ID pill
        out.println("<div class='info-pill'>");
        out.println("<span class='pill-icon'>🔖</span>");
        out.println("<div><div class='pill-label'>Request ID</div><div class='pill-value'>" + escapeHtml(requestId) + "</div></div>");
        out.println("</div>");

        // Source pill
        out.println("<div class='info-pill'>");
        out.println("<span class='pill-icon'>" + sourceEmoji + "</span>");
        out.println("<div><div class='pill-label'>Category</div><div class='pill-value'>" + sourceLabel + " Donation</div></div>");
        out.println("</div>");

        out.println("<div class='divider'></div>");

        // Buttons
        
        out.println("<a href='javascript:history.back()' class='btn-secondary'>← Scan Another QR</a>");

        out.println("</div>"); // card-body
        out.println("</div>"); // card

        out.println("<div class='footer-note'>Volunteer Delivery System &bull; " + escapeHtml(source) + "</div>");
        out.println("</body></html>");
    }

    private void printErrorPage(PrintWriter out, String errorMsg) {
        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'><head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
        out.println("<title>Error</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Nunito:wght@700;800&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("*{margin:0;padding:0;box-sizing:border-box;}");
        out.println("body{font-family:'Nunito',sans-serif;background:linear-gradient(135deg,#1a1a2e,#0f3460);min-height:100vh;display:flex;align-items:center;justify-content:center;padding:24px;}");
        out.println(".card{background:white;border-radius:24px;padding:40px 24px;text-align:center;max-width:400px;width:100%;}");
        out.println(".emoji{font-size:48px;}");
        out.println(".title{font-size:20px;font-weight:800;color:#dc2626;margin-top:12px;}");
        out.println(".msg{font-size:13px;color:#94a3b8;margin-top:8px;word-break:break-all;line-height:1.5;}");
        out.println(".btn{display:block;margin-top:24px;padding:14px;background:linear-gradient(135deg,#ef4444,#dc2626);color:white;font-family:'Nunito',sans-serif;font-weight:800;font-size:15px;border-radius:14px;text-decoration:none;}");
        out.println("</style></head><body>");
        out.println("<div class='card'>");
        out.println("<div class='emoji'>⚠️</div>");
        out.println("<div class='title'>Something Went Wrong</div>");
        out.println("<div class='msg'>" + escapeHtml(errorMsg) + "</div>");
        out.println("<a href='javascript:history.back()' class='btn'>← Try Again</a>");
        out.println("</div></body></html>");
    }

    private String escapeHtml(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
}