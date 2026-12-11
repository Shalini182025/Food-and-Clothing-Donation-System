/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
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
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;

/**
 *
 * @author user
 */
@WebServlet("/reg")
@MultipartConfig(maxFileSize = 1024 * 1024 * 100) //100mb
public class reg extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(true);

       
        String fname = request.getParameter("fname");
        String gender = request.getParameter("Gen");
        String mail = request.getParameter("Mailid");
        String pass = request.getParameter("Pass");
        String dob = request.getParameter("inputDate");
        String mobile = request.getParameter("num");
        String address = request.getParameter("add");

        
        String docType = request.getParameter("doc_list");

        
        Part profilePart = request.getPart("img");
        Part docPart = request.getPart("doc_img");

        InputStream profileImg = null;
        InputStream docImg = null;

        if (profilePart != null && profilePart.getSize() > 0) {
            profileImg = profilePart.getInputStream();
        }

        if (docPart != null && docPart.getSize() > 0) {
            docImg = docPart.getInputStream();
        }

        try {
            DbConnection db = new DbConnection();
            Connection con = db.getConnection();

            
            PreparedStatement ps = con.prepareStatement(
                    "SELECT Mailid FROM register WHERE Mailid=?");
            ps.setString(1, mail);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("msg", "Email already exists!");
                response.sendRedirect("User.jsp");
                return;
            }

            // 2) Insert Query (UPDATED)
            String sql = "INSERT INTO register VALUES (?,?,?,?,?,?,?,?,'NO',?,?,?)";

            PreparedStatement insertPs = con.prepareStatement(sql);
            insertPs.setInt(1,0);
            insertPs.setString(2, fname);
            insertPs.setString(3, gender);
            insertPs.setString(4, mail);
            insertPs.setString(5, PasswordUtils.hash(pass));
            insertPs.setString(6, dob);
            insertPs.setString(7, mobile);
            insertPs.setString(8, address);
             insertPs.setString(11, docType);
            
            if (profileImg != null) {
                insertPs.setBlob(9, profileImg);
            } else {
                insertPs.setNull(9, java.sql.Types.BLOB);
            }     
           
            if (docImg != null) {
                insertPs.setBlob(10, docImg);
            } else {
                insertPs.setNull(10, java.sql.Types.BLOB);
            }

            insertPs.executeUpdate();
            con.close();

            session.setAttribute("msg", "Registration Successful!");
            response.sendRedirect("User_login.jsp");

        } catch (Exception e) {
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
