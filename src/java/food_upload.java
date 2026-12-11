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
import java.text.SimpleDateFormat;

import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author user
 */
@WebServlet(urlPatterns = {"/food_upload"})
public class food_upload extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session=request.getSession(true);
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd h:mm:ss");
            java.util.Date de = new java.util.Date();
            String sdte = sdf.format(de);
            int price = 0;
            String f_name="",Mail_id="",number="",loc1="",lat="",lan="",FTYPE="",R_Time="",fitem="";
            String saveFile="",l="",ln="",mname="",dob="",celno="",typ="";
            String sex="",voterno="",email="",bg="",pstreet="",cstreet="",parea="",carea="",pcity="",ccity="";
            String ppinno="",cpinno="",pass="",repass="";
            int fileidnum=0,downloadcount=0,vc=0;
            String expected_date="";
            System.out.println(expected_date);
            String status2="";

            // Create a factory for disk-based file items
            DiskFileItemFactory factory = new DiskFileItemFactory();

            // Set factory constraints
            factory.setSizeThreshold(4012);

            // Create a new file upload handler
            ServletFileUpload upload = new ServletFileUpload(factory);

            List items = null;
            try {
                items = upload.parseRequest(request);
            } catch (FileUploadException e) {
                e.printStackTrace();
            }

            byte[] data = null;
            String fileName = null;

            Iterator iter = items.iterator();
            while (iter.hasNext()) {
                FileItem item = (FileItem) iter.next();

                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString();

                    if (name.equalsIgnoreCase("f_name")) {
                        f_name = value;
                    } 
                    else if (name.equalsIgnoreCase("Mail_id")) {
                        Mail_id = value;
                    } 
                    else if (name.equalsIgnoreCase("number")) {
                        number = value;
                    }
                    else if (name.equalsIgnoreCase("loc1")) {
                        loc1 = value;
                    }
                    else if (name.equalsIgnoreCase("lat")) {
                        lat = value;
                    }
                    else if (name.equalsIgnoreCase("lan")) {
                        lan = value;
                    }
                    else if (name.equalsIgnoreCase("FTYPE")) {
                        FTYPE = value;
                    }
                    else if (name.equalsIgnoreCase("R_Time")) {
                        R_Time = value;
                    }
                    else if (name.equalsIgnoreCase("fitem")) {
                        fitem = value;
                    }
                     else if (name.equalsIgnoreCase("expiry_datetime")) {
                        expected_date = value;
                    }
                } else {
                    data = item.get();
                    fileName = item.getName();
                }
            }

            saveFile = fileName;
            String path1 = request.getSession().getServletContext().getRealPath("/");
            String strPath1 = path1 + "\\" + saveFile;
            File ff1 = new File(strPath1);
            FileOutputStream fileOut1 = new FileOutputStream(ff1);
            fileOut1.write(data, 0, data.length);
            fileOut1.flush();
            fileOut1.close();
            out.println(saveFile);

            FileInputStream fis11 = null;
            File image1 = new File(strPath1);
            fis11 = new FileInputStream(image1);

            Connection con7 = null;
            PreparedStatement st7 = null;

            Class.forName("com.mysql.jdbc.Driver");
            con7 = DbConnection.openConnection();

            st7 = con7.prepareStatement("insert into food_upload values (?,?,?,?,?,?,?,?,?,'NO',?,?,?,'Not_Expired')");
            st7.setInt(1, 0);
            st7.setString(2, f_name);
            st7.setString(3, Mail_id);
            st7.setString(4, number);
            st7.setString(5, loc1);
            st7.setString(6, lat);
            st7.setString(7, lan);
            st7.setString(8, FTYPE);
            st7.setString(10, R_Time);
            st7.setString(11, fitem);
             st7.setString(12, expected_date);
            if (fileName != "")
                st7.setBinaryStream(9, (InputStream) fis11, (int) (image1.length()));
            else
                st7.setBinaryStream(9, null);

            int i = st7.executeUpdate();
            session.setAttribute("msg", "Successfully Upload");
            response.sendRedirect("food_uploaded.jsp");

        } catch (Exception e) {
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
        return "Short description";
    }
}

