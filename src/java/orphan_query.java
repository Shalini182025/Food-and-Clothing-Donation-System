

import Connection.DbConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/orphan_query")
public class orphan_query extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String p_name = request.getParameter("p_name");
        String mail = request.getParameter("mail");
        String doctor_id = request.getParameter("doctor_id"); // <-- match JSP select name
        String query = request.getParameter("query");           // <-- match JSP textarea name

        DbConnection db = new DbConnection();
        try {
            String sql = "INSERT INTO rply(orphan_name, orphan_mail, delivery_id, query, status, ans) " +
                         "VALUES('" + p_name + "', '" + mail + "', '" + doctor_id + "', '" + query + "', 'Waiting', '')";

            int result = db.Insert(sql);

            if(result > 0){
                request.getSession().setAttribute("msg", "Query Sent Successfully!");
            } else {
                request.getSession().setAttribute("msg", "Error: Query not saved.");
            }

        } catch(Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("msg", "Error sending query.");
        }

        response.sendRedirect("orphan_query.jsp");
    }
}
