/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author mvinoth
 */
@WebServlet(urlPatterns = {"/delivery_login"})
public class delivery_login extends HttpServlet {

    /**
     * Processes requests for both HTTP
     * <code>GET</code> and
     * <code>POST</code> methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
           HttpSession session=request.getSession(true);
        try {
            String name=request.getParameter("mail");
            String pass=request.getParameter("Pass");
            DbConnection db=new DbConnection();
                java.sql.PreparedStatement ps = db.getConnection().prepareStatement(
                        "SELECT * FROM add_deliveryperson WHERE mail=?");
                ps.setString(1, name);
                ResultSet rs=ps.executeQuery();
                if(rs.next())
                {
                    if (!PasswordUtils.matches(pass, rs.getString("Pass"))) {
                        rs.close();
                        ps.close();
                        session.setAttribute("msg","Invalid user name and password");
                        response.sendRedirect("delivery_login.jsp");
                        return;
                    }
                    int id=rs.getInt("ID");
                session.setAttribute("msg","Successfully Login");
                   session.setAttribute("U_Id",id);
                     session.setAttribute("User",name);
                response.sendRedirect("delivery_home.jsp");
                }
             else
            {
                
               
               session.setAttribute("msg","Invalid user name and password");
                response.sendRedirect("delivery_login.jsp");
               
                
            }
        }
        catch(Exception e)
        {
            out.println(e);
        } 
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP
     * <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP
     * <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
}
