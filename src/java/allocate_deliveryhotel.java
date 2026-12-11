import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Iterator;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import Connection.DbConnection;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(urlPatterns = {"/allocate_deliveryhotel"})
public class allocate_deliveryhotel extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            String h_name="", Mail_id = "", number = "", loc1 = "", lat = "", lan = "", FTYPE = "", fitem = "", fname = "", num = "", Mailid = "", add = "", UID = "", dname = "", mail = "",route1="",route2="",orphan_lat="",orphan_lan="",delivery_lat="",delivery_lan="",lat1="",lan1="",lat2="",lan2="";

            // Create a factory for disk-based file items
            DiskFileItemFactory factory = new DiskFileItemFactory();
            factory.setSizeThreshold(4012);

            // Create a new file upload handler
            ServletFileUpload upload = new ServletFileUpload(factory);

            // Parse the request
            List<FileItem> items = upload.parseRequest(request);
            byte[] data = null;
            String fileName = null;

            // Process the uploaded items
            for (FileItem item : items) {
                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString();

                    switch (name) {
                        case "h_name":
                            h_name = value;
                            break;
                        case "Mail_id":
                            Mail_id = value;
                            break;
                        case "number":
                            number = value;
                            break;
                        case "loc1":
                            loc1 = value;
                            break;
                        case "lat":
                            lat = value;
                            break;
                        case "lan":
                            lan = value;
                            break;
                        case "FTYPE":
                            FTYPE = value;
                            break;
                        case "fitem":
                            fitem = value;
                            break;
                        case "fname":
                            fname = value;
                            break;
                        case "num":
                            num = value;
                            break;
                        case "Mailid":
                            Mailid = value;
                            break;
                        case "add":
                            add = value;
                            break;
                        case "UID":
                            UID = value;
                            break;
                        case "dname":
                            dname = value;
                            break;
                        case "mail":
                            mail = value;
                            break;
                            case "route1":
                            route1 = value;
                            break;
                                case "route2":
                            route2 = value;
                            break;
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

            Class.forName("com.mysql.jdbc.Driver");

            // Database connection
            try (Connection con7 = DbConnection.openConnection()) {
                String query = "SELECT * FROM allocate_deliveryhotel WHERE mail=?";
                try (PreparedStatement st = con7.prepareStatement(query)) {
                    st.setString(1, fname);
                    try (ResultSet rs = st.executeQuery()) {
                        if (rs.next()) {
                            session.setAttribute("msg", "Already exists. Please check values.");
                            response.sendRedirect("allocate_deliveryhotel.jsp");
                            return;
                        }
                    }
                }

                String insertQuery = "INSERT INTO allocate_deliveryhotel (UID, h_name, Mail_id, number, loc1, lat, lan, FTYPE, fitem, fname, num, Mailid, `add`,dname,mail,route1,route2,status1,status2,cmp,orphan_lat,orphan_lan,delivery_lat,delivery_lan,lat1,lan1,lat2,lan2) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?,?,?,?,?,?,'NO',?,?,?,?,?,?,?,?)";
                try (PreparedStatement st7 = con7.prepareStatement(insertQuery)) {
                    st7.setString(1, UID);
                    st7.setString(2, h_name);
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
                    st7.setString(20, orphan_lat);
                    st7.setString(21, orphan_lan);
                    st7.setString(22, delivery_lat);
                    st7.setString(23, delivery_lan);
                    st7.setString(24, lat1);
                    st7.setString(25, lan1);
                    st7.setString(26, lat2);
                    st7.setString(27, lan2);
                    
                    int i = st7.executeUpdate();
                      if (i > 0) {
                        // Update hotel_reqorphnage table to set sts to 'YES'
                        String updateStatusQuery = "UPDATE hotel_reqorphnage SET sts = 'YES' WHERE UID = ?";
                        try (PreparedStatement updateSt = con7.prepareStatement(updateStatusQuery)) {
                            updateSt.setString(1, UID); // Use SID here for updating
                            updateSt.executeUpdate();
                        }

                        session.setAttribute("msg", "Successfully Allocated.");
                        response.sendRedirect("viewhotel_req.jsp");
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
