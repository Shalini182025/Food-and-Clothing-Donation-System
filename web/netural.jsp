<%@ page import="Connection.DbConnection" %>
<%@page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <title> Product Ranking Application Based</title>
        <meta name="keywords" content="orange sea, free website templates, CSS, HTML" />
        <meta name="description" content="Orange Sea is a free website template from tooplate.com" />
        <link href="tooplate_style.css" rel="stylesheet" type="text/css" />

    </head>
    <body id="fp_body">

        <div id="tooplate_fp_100_wrapper-2">
            <div id="tooplate_fp_wrapper-2">

                <div id="tooplate_top"></div>

                <div id="tooplate_header">
                    <div id="site_title"><h1><a rel="" href="#"></a></h1></div>
                    <div id="tooplate_menu">
                       

               <ul>
                <li><a href="userhome.jsp">Home</a></li>
                <li><a href="userhome1.jsp">category</a></li>
                <li><a href="rating.jsp" class="current">Rating</a></li>
                <li><a href="userhome_1.jsp">Graph</a></li>
                 <li><a href="userhome_2.jsp">category Graph</a></li>
                                <li><a href="logout.jsp">logout</a></li>
            </ul> 

                           	
                    </div> <!-- end of tooplate_menu -->
                </div> <!-- end of forever header -->

                <div id="tooplate_middle" style="overflow: auto">
                    <%
                        String cat = "company";
                        session.setAttribute("FTYPE", "FTYPE");
                        String id = request.getParameter("id1");
                        Statement st1;

                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection con1 = DbConnection.openConnection();

                            String qry1 = "select * from user_review where fname='" + id + "' order by time DESC";
                            System.out.println(qry1);
                            Statement st1s = con1.createStatement();
                            ResultSet rss = st1s.executeQuery("select max(Total)as total from user_review where FTYPE='" + cat + "' and fname='" + id + "'");
                            System.out.println("select max(Total)as total from user_review where FTYPE='" + cat + "' and fname='" + id + "'");

                            st1 = con1.createStatement();
                            ResultSet rs1 = st1.executeQuery(qry1);
                            int f1 = 0;
                            while (rs1.next()) {

                                double f = rs1.getDouble(4);

                                System.out.println(f);


                                if (f>= 0&&f<=1) {
                                    f1++;
                    %>



                    <div style="color: navy"> MESSAGE: <%=rs1.getString(2)%></div> <br>
                        <div style="color: navy"> SCORE: <%=rs1.getString(4)%></div><br>
                            <div style="color: navy"> Opinion words: <%=rs1.getString(5)%></div><br>
                                <div style="color: navy"> Normal Words: <%=rs1.getString(6)%></div>
                                <div style="color: navy">User Name: <%=rs1.getString(1)%></div>

                                <br>

                                    <br>
                                        <%
                                                }

                                            }
                                            if (f1 == 0) {
                                        %>
                                        <div style="color: navy"> Feedback not found</div><br></br>
                                        <%                     }
                                            } catch (Exception e) {
                                                e.printStackTrace();
                                            }






                                        %>
                                        </div> <!-- end of middle -->

                                        <div id="tooplate_main">




                                        </div> <!-- end of main -->

                                        </div> <!-- end of fp wrapper -->
                                        </div> <!-- end of fp 100% wrapper -->

                                        <div id="tooplate_footer_wrapper">
                                            <div id="tooplate_footer">

                                                 <a href="#"></a>

                                            </div>
                                        </div>

                                        </body>
                                        </html>
