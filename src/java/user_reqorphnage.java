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
@WebServlet(urlPatterns = {"/user_reqorphnage"})
public class user_reqorphnage extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            String f_name = "", Mail_id = "", number = "", loc1 = "", lat = "", lan = "", FTYPE = "", fitem = "", fname = "", num = "", Mailid = "", add = "", S_no = "",status="NO",delivery_status="NO",orphan_lat="",orphan_lan="";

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
                        case "f_name":
                            f_name = value;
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
                        case "S_no":
                            S_no = value;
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
            Class.forName("com.mysql.jdbc.Driver");

            // Database connection
            try (Connection con7 = DbConnection.openConnection()) {
                String insertQuery = "INSERT INTO user_reqorphnage (S_no, f_name, Mail_id, number, loc1, lat, lan, FTYPE, fitem, fname, num, Mailid,`add`,sts,delivery_status,orphan_lat,orphan_lan) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?,?,?,?)";
                try (PreparedStatement st7 = con7.prepareStatement(insertQuery)) {
                    st7.setString(1, S_no);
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
                    st7.setString(14, status);
                    st7.setString(15, delivery_status);
                    st7.setString(16, orphan_lat);
                    st7.setString(17, orphan_lan);
                    
                    

                    int i = st7.executeUpdate();

                    // Update the sts field in userfood_upload table
                    String updateQuery = "UPDATE food_upload SET sts = 'YES' WHERE S_no = ?";
                    try (PreparedStatement updateSt = con7.prepareStatement(updateQuery)) {
                        updateSt.setString(1, S_no);
                        int rowsUpdated = updateSt.executeUpdate();

                        if (rowsUpdated > 0) {
                            System.out.println("Updated sts to YES for " + S_no);
                        }
                    }

                    session.setAttribute("msg", "Requested Successfully.");
                    response.sendRedirect("viewuser_extrafood.jsp");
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
