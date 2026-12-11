/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import Connection.DbConnection;
import java.awt.image.BufferedImage;
import java.awt.image.DataBuffer;
import java.awt.image.Raster;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.ResultSet;
import javax.imageio.ImageIO;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author admin
 */
@MultipartConfig(maxFileSize = 222892715)
@WebServlet(urlPatterns = {"/hotel_log"})
public class hotel_log extends HttpServlet {
   private String extractFN(Part part) 
     {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length()-1);
            }
        }
        return "";
    }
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
               DbConnection connection=new DbConnection();
            String name=request.getParameter("hname");
            String pass=request.getParameter("Pass");
                java.sql.PreparedStatement ps = connection.getConnection().prepareStatement(
                        "SELECT * FROM hotel_reg WHERE hname=?");
                ps.setString(1, name);
                ResultSet rs=ps.executeQuery();
          if(rs.next())
          { 
                  if (!PasswordUtils.matches(pass, rs.getString("Pass"))) {
                      rs.close();
                      ps.close();
                      session.setAttribute("msg","Invalid user name and password");
                      response.sendRedirect("hotel_log.jsp");
                      return;
                  }
              String st=rs.getString("sts");
              if(st.equals("Rejected"))
              {
                  session.setAttribute("msg","Account Is Rejected!...........");
                  response.sendRedirect("hotel_reg.jsp");
              }
              else
              if(st.equals("NO"))
              {
                  session.setAttribute("msg","Approval Is Must!...........");
                  response.sendRedirect("hotel_log.jsp");
              }
              
              else
            {
               int id=rs.getInt("ID");
                session.setAttribute("msg","Successfully Login");
                   session.setAttribute("U_Id",id);
                     session.setAttribute("User",name);
                response.sendRedirect("hotel_home.jsp");
            }
          }
             else
            {
               
                
               session.setAttribute("msg","Invalid user name and password");
                response.sendRedirect("hotel_log.jsp");
                
                
            }
        }
       catch(Exception ex)
        {
            out.println(ex);
        } 
        finally {            
            out.close();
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