import Connection.DbConnection;
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/Orphan_add_account")
public class Orphan_add_account extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Donor details (hidden fields)
            int Orphan_id = Integer.parseInt(request.getParameter("Orphan_id"));
            String Orphan_name = request.getParameter("Orphan_name");
            String Orphan_mail = request.getParameter("Orphan_mail");

            // Card details
            String cardType = request.getParameter("Card_Type");
            String cardBrand = request.getParameter("cards");
            String cardHolder = request.getParameter("Cardholder_Name");
            String cardNumber = request.getParameter("Card_Number");
            String expireDate = request.getParameter("Expire_Date");
            String cvv = request.getParameter("Cvv");
            String pin = request.getParameter("Pin");

            // Load Driver
            Class.forName("com.mysql.jdbc.Driver");

            // Connect to DB
            Connection con = DbConnection.openConnection();

            // 1. Check if card number already exists
            String checkSql = "SELECT * FROM orphanage_account WHERE Card_Number = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkSql);
            checkStmt.setString(1, cardNumber);
            ResultSet rsCheck = checkStmt.executeQuery();

            if (rsCheck.next()) {
                // Card number exists
                HttpSession session = request.getSession();
                session.setAttribute("msg", "This card number is already in use. Please use another card.");
                response.sendRedirect("Orphanage_Add_Account.jsp");
                con.close();
                return;
            }

            // 2. Insert new account
            String sql = "INSERT INTO orphanage_account VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,'0','NO')";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, 0); // auto-increment ID
            ps.setInt(2, Orphan_id);
            ps.setString(3, Orphan_name);
            ps.setString(4, Orphan_mail);
            ps.setString(5, cardType);
            ps.setString(6, cardBrand);
            ps.setString(7, cardHolder);
            ps.setString(8, cardNumber);
            ps.setString(9, expireDate);
            ps.setString(10, cvv);
            ps.setString(11, pin);

            int row = ps.executeUpdate();

            HttpSession session = request.getSession();
            if (row > 0) {
                session.setAttribute("msg", "Account added successfully!");
                response.sendRedirect("Orphanage_Add_Account.jsp");
            } else {
                session.setAttribute("msg", "Failed to add account. Try again!");
                response.sendRedirect("Orphanage_Add_Account.jsp");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("msg", "Error: " + e.getMessage());
            response.sendRedirect("Orphanage_Add_Account.jsp");
        }
    }
}
