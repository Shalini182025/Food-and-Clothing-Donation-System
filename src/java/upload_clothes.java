import Connection.DbConnection;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/upload_clothes")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5) // 5MB max
public class upload_clothes extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null; // added connection variable

        try {
            // Load JDBC driver
            Class.forName("com.mysql.jdbc.Driver");
            con = DbConnection.openConnection();

            // Get form data
            int donorId = Integer.parseInt(request.getParameter("donorId"));
            String donorName = request.getParameter("donorName");
            String donor_mail=request.getParameter("donor_mail");
            String clothesType = request.getParameter("clothesType");
            String targetGroup = request.getParameter("targetGroup");
            String size = request.getParameter("size");
            String condition = request.getParameter("condition");
            String color = request.getParameter("color");
            String brand = request.getParameter("brand");
            String description = request.getParameter("description");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String donor_num=request.getParameter("donor_number");
            String address=request.getParameter("address");
            String lat=request.getParameter("lat");
            String long1=request.getParameter("long");
             String status="NO";

            Part imagePart = request.getPart("image"); // get the uploaded image
            InputStream imageInputStream = null;
            if (imagePart != null && imagePart.getSize() > 0) {
                imageInputStream = imagePart.getInputStream();
            }
           

            // Insert data into database
            String sql = "INSERT INTO clothes_donations "
                    + "(donor_id, donor_name, clothes_type, target_group, size, condition_clothes, color, brand, description, quantity, image,sts,donor_num,address,lat,lan,donor_mail) "
                    + "VALUES (?, ?, ?,?, ?, ?, ?, ?, ?, ?, ?, ?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donorId);
            ps.setString(2, donorName);
           
            ps.setString(3, clothesType);
            ps.setString(4, targetGroup);
            ps.setString(5, size);
            ps.setString(6, condition);
            ps.setString(7, color);
            ps.setString(8, brand);
            ps.setString(9, description);
            ps.setInt(10, quantity);
            ps.setString(12,status);
            ps.setString(13,donor_num);
            ps.setString(14,address);
            ps.setString(15,lat);
            ps.setString(16,long1);
             ps.setString(17, donor_mail);

            if (imageInputStream != null) {
                ps.setBlob(11, imageInputStream);
            } else {
                ps.setNull(11, java.sql.Types.BLOB);
            }

            int row = ps.executeUpdate();
            if (row > 0) {
                request.getSession().setAttribute("msg", "Clothes uploaded successfully!");
            } else {
                request.getSession().setAttribute("msg", "Error uploading clothes. Try again!");
            }

            ps.close();
            response.sendRedirect("upload_clothes.jsp"); // redirect back to form page

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("msg", "Error: " + e.getMessage());
            response.sendRedirect("upload_clothes.jsp");
        } finally {
            // Close connection safely
            try {
                if (con != null) con.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
    