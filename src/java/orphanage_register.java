/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import Connection.DbConnection;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;


@WebServlet("/orphanage_register")
@MultipartConfig(maxFileSize = 1024 * 1024 * 100) //100mb
public class orphanage_register extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(true);

       
        String fname = request.getParameter("fname");
        String mail = request.getParameter("Mailid");
        String pass = request.getParameter("Pass");
        String mobile = request.getParameter("num");
        String address = request.getParameter("address");
String lat = request.getParameter("lat");
String lan = request.getParameter("long");
   String aadhar = request.getParameter("aadhar");     
        String docType = request.getParameter("doc_type");

        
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
                    "SELECT Mailid,aadhar FROM orphanage_reg WHERE Mailid=? and aadhar=?");
            ps.setString(1, mail);
            ps.setString(2, aadhar);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("msg", "Email already exists!");
                response.sendRedirect("orphanage_reg.jsp");
                return;
            }

            // 2) Insert Query (UPDATED)
            String sql = "INSERT INTO orphanage_reg VALUES (?,?,?,?,?,?,'NO',?,?,?,?,?,?)";

            PreparedStatement insertPs = con.prepareStatement(sql);
            insertPs.setInt(1,0);
            insertPs.setString(2, fname);
            insertPs.setString(3, mail);
            insertPs.setString(4, PasswordUtils.hash(pass));
            insertPs.setString(5, mobile);
            insertPs.setString(6, address);
            insertPs.setString(9, lan);
            insertPs.setString(8, lat);
            insertPs.setString(12, aadhar);
            insertPs.setString(11, docType);
            
            if (profileImg != null) {
                insertPs.setBlob(7, profileImg);
            } else {
                insertPs.setNull(7, java.sql.Types.BLOB);
            }     
           
            if (docImg != null) {
                insertPs.setBlob(10, docImg);
            } else {
                insertPs.setNull(10, java.sql.Types.BLOB);
            }

            insertPs.executeUpdate();
            con.close();

            session.setAttribute("msg", "Registration Successful!");
            response.sendRedirect("orphanage_login.jsp");

        } catch (Exception e) {
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
