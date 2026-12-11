import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

@WebServlet(urlPatterns = {"/hotel_reqorphnage"})
public class hotel_reqorphnage extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            String h_name = "", Mail_id = "", number = "", loc1 = "", lat = "", lan = "", FTYPE = "", fitem = "", fname = "", num = "", Mailid = "", add = "", ID = "",delivery_status="NO",orphan_lat="",orphan_lan="";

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
                        case "ID":
                            ID = value;
                            break;
                        case "orphan_lat":
                            orphan_lat = value;
                            break;
                        case "orphan_lan":
                            orphan_lan = value;
                            break;
                        
                    }
                } else {
                    data = item.get();
                    fileName = item.getName();
                }
            }

            // Load the MySQL driver
            Class.forName("com.mysql.jdbc.Driver");

            // Database connection
            try (Connection con7 = DbConnection.openConnection()) {

                // Insert new record into hotel_reqorphnage
                String insertQuery = "INSERT INTO hotel_reqorphnage (ID, h_name, Mail_id, number, loc1, lat, lan, FTYPE, fitem, fname, num, Mailid, `add`,sts,delivery_status,orphan_lat,orphan_lan) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,'NO',?,?,?)";
                try (PreparedStatement st7 = con7.prepareStatement(insertQuery)) {
                    st7.setString(1, ID);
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
                    st7.setString(14,delivery_status);
                    st7.setString(15,orphan_lat);
                    st7.setString(16,orphan_lan);
                    
                    
                    

                    int i = st7.executeUpdate();
                    if (i > 0) {
                        // Update the hotelfood_upload table after successful insertion
                        String updateQuery = "UPDATE hotelfood_upload SET sts = 'YES' WHERE ID = ?";
                        try (PreparedStatement stUpdate = con7.prepareStatement(updateQuery)) {
                            stUpdate.setString(1, ID);  // Assuming ID is the identifier
                            int updateCount = stUpdate.executeUpdate();
                            if (updateCount > 0) {
                                session.setAttribute("msg", "Successfully booked and status updated.");
                                response.sendRedirect("view_extrafood.jsp");
                            } else {
                                session.setAttribute("msg", "Error occurred while updating status.");
                                response.sendRedirect("User.jsp");
                            }
                        }
                    } else {
                        session.setAttribute("msg", "Error occurred while booking.");
                        response.sendRedirect("User.jsp");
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
        return "Handles hotel requests for orphanages.";
    }
}
