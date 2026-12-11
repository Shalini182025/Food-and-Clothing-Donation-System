

import Connection.DbConnection;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.PreparedStatement;

@WebServlet("/delivery_reply")
public class delivery_reply extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String ans = request.getParameter("ans");
        String id = request.getParameter("id");

        DbConnection db = new DbConnection();
        try {
            String sql = "UPDATE rply SET ans=?, status=? WHERE id=?";
            PreparedStatement ps = db.getConnection().prepareStatement(sql);
            ps.setString(1, ans);
            ps.setString(2, "Replied");
            ps.setInt(3, Integer.parseInt(id));
            ps.executeUpdate();

            request.getSession().setAttribute("msg", "Reply Sent Successfully!");
        } catch(Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("msg", "Error sending reply.");
        }
        response.sendRedirect("delivery_reply.jsp");
    }
}
