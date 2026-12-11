import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import java.util.List;

@WebServlet(urlPatterns = {"/allocate_deliveryclothes"})
public class allocate_deliveryclothes extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            // Initialize form field variables
            String f_name = "", Mail_id = "", number = "", loc1 = "", lat = "", lan = "", FTYPE = "", fitem = "";
            String fname = "", num = "", Mailid = "", add = "", SID = "",urc="", dname = "", mail = "", route1 = "", route2 = "",orphan_lat="",orphan_lan="",delivery_lat="",delivery_lan="",lat1="",lan1="",lat2="",lan2="";
            
            // Set up file upload
            DiskFileItemFactory factory = new DiskFileItemFactory();
            factory.setSizeThreshold(4012);
            ServletFileUpload upload = new ServletFileUpload(factory);

            // Parse the request and retrieve file and form fields
            List<FileItem> items = upload.parseRequest(request);
            byte[] data = null;
            String fileName = null;

            for (FileItem item : items) {
                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString();

                    // Map form fields to variables
                    switch (name) {
                        case "f_name": f_name = value; break;
                        case "donor_mail": Mail_id = value; break;
                        case "number": number = value; break;
                        case "loc1": loc1 = value; break;
                        case "lat": lat = value; break;
                        case "lan": lan = value; break;
                        case "FTYPE": FTYPE = value; break;
                        case "fitem": fitem = value; break;
                        case "fname": fname = value; break;
                        case "num": num = value; break;
                        case "Mailid": Mailid = value; break;
                        case "add": add = value; break;
                        case "SID": SID = value; break; // Retrieve SID from the form
                        case "dname": dname = value; break;
                        case "mail": mail = value; break;
                        case "route1": route1 = value; break;
                        case "route2": route2 = value; break;
                        case "urc": urc = value; break;
                         case "orphan_lat": orphan_lat = value; break;
                        case "orphan_lan": orphan_lan = value; break;
                         case "delivery_lat": delivery_lat = value; break;
                        case "delivery_lan": delivery_lan = value; break;
                        case "lat1": lat1 = value; break;
                        case "lan1": lan1 = value; break;
                         case "lat2": lat2 = value; break;
                        case "lan2": lan2 = value; break;
                        
                    }
                } else {
                    data = item.get();
                    fileName = item.getName();
                }
            }

            // Database connection
            Class.forName("com.mysql.jdbc.Driver");
            try (Connection con7 = DbConnection.openConnection()) {

                // Check if the record already exists
                String query = "SELECT * FROM allocate_deliveryclothes WHERE mail=?";
                try (PreparedStatement st = con7.prepareStatement(query)) {
                    st.setString(1, fname);
                    try (ResultSet rs = st.executeQuery()) {
                        if (rs.next()) {
                            session.setAttribute("msg", "Already exists. Please check values.");
                            response.sendRedirect("User.jsp");
                            return;
                        }
                    }
                }

                // Insert into allocate_deliveryuser table
                String insertQuery = "INSERT INTO allocate_deliveryclothes (SID, f_name, Mail_id, number, loc1, lat, lan, FTYPE, fitem, fname, num, Mailid, `add`, dname, mail, route1, route2, status1, status2,cmp,request_id,orphan_lat,orphan_lan,delivery_lat,delivery_lan,lat1,lan1,lat2,lan2) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,'NO',?,?,?,?,?,?,?,?,?)";
                try (PreparedStatement st7 = con7.prepareStatement(insertQuery)) {
                    st7.setString(1, SID); // Use SID here
                    st7.setString(2, f_name);
                    st7.setString(3, Mail_id);
                    st7.setString(4, number);
                    st7.setString(5, loc1);
                    st7.setString(6, lat);
                    st7.setString(7, lan);
                    st7.setString(8, FTYPE);
                    st7.setString(9, fitem);
                    st7.setString(10, fname);
                    st7.setString(11, num);
                    st7.setString(12, Mailid);
                    st7.setString(13, add);
                    st7.setString(14, dname);
                    st7.setString(15, mail);
                    st7.setString(16, route1);
                    st7.setString(17, route2);
                    st7.setString(18, "");
                    st7.setString(19, "");
                    st7.setString(20, urc);
                    st7.setString(21, orphan_lat);
                    st7.setString(22, orphan_lan);
                    st7.setString(23, delivery_lat);
                    st7.setString(24, delivery_lan);
                    st7.setString(25, lat1);
                    st7.setString(26, lan1);
                    st7.setString(27, lat2);
                    st7.setString(28, lan2);
                    

                    int i = st7.executeUpdate();

                    if (i > 0) {
                        // Update user_reqorphnage table to set sts to 'YES'
                        String updateStatusQuery = "UPDATE user_req_clothes SET sts = 'YES' WHERE URC = ?";
                        try (PreparedStatement updateSt = con7.prepareStatement(updateStatusQuery)) {
                            updateSt.setString(1, urc); // Use SID here for updating
                            updateSt.executeUpdate();
                        }

                        session.setAttribute("msg", "Successfully Allocated .");
                        response.sendRedirect("View_Clothes_Req.jsp");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println(e);
        } finally {
            out.close();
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
        return "Handles allocation of delivery users.";
    }
}
