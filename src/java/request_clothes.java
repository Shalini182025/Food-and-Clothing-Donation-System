import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(urlPatterns = {"/request_clothes"})
public class request_clothes extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession(true);

        try (PrintWriter out = response.getWriter()) {
            // Get and validate S_no
            String sNoStr = request.getParameter("S_no");
            if (sNoStr == null || sNoStr.trim().isEmpty()) {
                session.setAttribute("msg", "Error: Donation ID is missing.");
                response.sendRedirect("viewuser_extrafood.jsp");
                return;
            }

            int S_no = 0;
            try {
                S_no = Integer.parseInt(sNoStr);
            } catch (NumberFormatException nfe) {
                session.setAttribute("msg", "Invalid Donation ID.");
                response.sendRedirect("viewuser_extrafood.jsp");
                return;
            }

            // Get other parameters safely
           
            String f_name = request.getParameter("f_name") != null ? request.getParameter("f_name") : "";
            String FTYPE = request.getParameter("FTYPE") != null ? request.getParameter("FTYPE") : "";
            String fitem = request.getParameter("fitem") != null ? request.getParameter("fitem") : "";
            String fname = request.getParameter("fname") != null ? request.getParameter("fname") : "";
            String num = request.getParameter("num") != null ? request.getParameter("num") : "";
            String Mailid = request.getParameter("Mailid") != null ? request.getParameter("Mailid") : "";
            String add = request.getParameter("add") != null ? request.getParameter("add") : "";
            String donor_id =request.getParameter("donor_id") != null ? request.getParameter("donor_id") : "";
            String donor_num =request.getParameter("donor_num") != null ? request.getParameter("donor_num") : "";
            String donor_address =request.getParameter("address") != null ? request.getParameter("address") : "";
            String lat =request.getParameter("lat") != null ? request.getParameter("lat") : "";
            String long1 =request.getParameter("lan") != null ? request.getParameter("lan") : "";
            String donor_mail =request.getParameter("donor_mail") != null ? request.getParameter("donor_mail") : "";
            String orphan_lat =request.getParameter("orphan_lat") != null ? request.getParameter("orphan_lat") : "";
            String orphan_lan =request.getParameter("orphan_lan") != null ? request.getParameter("orphan_lan") : "";
            // Load JDBC driver
            Class.forName("com.mysql.jdbc.Driver");

            try (Connection con = DbConnection.openConnection()) {

                // Insert into user_req_clothes
                String insertQuery = "INSERT INTO user_req_clothes VALUES (?, ?,?, ?, ?, ?, ?, ?, ?,?, 'NO',?,?,?,?,?,'NO',?,?)";
                try (PreparedStatement ps = con.prepareStatement(insertQuery)) {
                    ps.setInt(1, 0);
                    ps.setString(2, sNoStr);
                   
                    ps.setString(3, f_name);
                    ps.setString(4, FTYPE);
                    ps.setString(5, fitem);
                    ps.setString(6, fname);
                    ps.setString(7, num);
                    ps.setString(8, Mailid);
                    ps.setString(9, add);
                     ps.setString(10, donor_id);
                       ps.setString(11,donor_num );
                       ps.setString(12,donor_address );
                        ps.setString(13,lat);
                         ps.setString(14,long1);
                          ps.setString(15,donor_mail);
                           ps.setString(16,orphan_lat);
                            ps.setString(17,orphan_lan);
                         
                        
                       
                       
                     
                    ps.executeUpdate();
                }

                // Update clothes_donations table
                String updateQuery = "UPDATE clothes_donations SET sts = 'YES' WHERE id = ?";
                try (PreparedStatement ps2 = con.prepareStatement(updateQuery)) {
                    ps2.setInt(1, S_no);
                    ps2.executeUpdate();
                }

                session.setAttribute("msg", "Requested Successfully.");
                response.sendRedirect("view_clothes.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            try (PrintWriter out = response.getWriter()) {
                out.println("Error: " + e.getMessage());
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Handles clothes booking requests from orphanages.";
    }
}
