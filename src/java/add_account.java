import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import Connection.DbConnection;

@WebServlet("/add_account")
public class add_account extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Donor details (hidden fields)
            int donorId = Integer.parseInt(request.getParameter("donor_id"));
            String donorName = request.getParameter("donor_name");
            String donorEmail = request.getParameter("donor_email");

            // Card details
            String cardType = request.getParameter("Card_Type");
            String cardBrand = request.getParameter("cards");
            String cardHolder = request.getParameter("Cardholder_Name");
            String cardNumber = request.getParameter("Card_Number");
            String expireDate = request.getParameter("Expire_Date");
            String cvv = request.getParameter("Cvv");
            String pin = request.getParameter("Pin");

            // Load Driver
            // Connect to DB
            Connection con = DbConnection.openConnection();

            // 1. Check if card number already exists
            String checkSql = "SELECT * FROM donor_account WHERE Card_Number = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkSql);
            checkStmt.setString(1, cardNumber);
            ResultSet rsCheck = checkStmt.executeQuery();

            if (rsCheck.next()) {
                // Card number exists
                HttpSession session = request.getSession();
                session.setAttribute("msg", "This card number is already in use. Please use another card.");
                response.sendRedirect("add_account.jsp");
                con.close();
                return;
            }

            // 2. Insert new account
            String sql = "INSERT INTO donor_account VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,'100000','NO')";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, 0); // auto-increment ID
            ps.setInt(2, donorId);
            ps.setString(3, donorName);
            ps.setString(4, donorEmail);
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
                response.sendRedirect("view_account.jsp");
            } else {
                session.setAttribute("msg", "Failed to add account. Try again!");
                response.sendRedirect("add_account.jsp");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("msg", "Error: " + e.getMessage());
            response.sendRedirect("add_account.jsp");
        }
    }
}
