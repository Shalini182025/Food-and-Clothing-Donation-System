<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>FOOD WASTAGES MANAGEMENT</title>
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <meta content="" name="keywords">
  <meta content="" name="description">

  <!-- Favicons -->
  <link href="img/favicon.png" rel="icon">
  <link href="img/apple-touch-icon.png" rel="apple-touch-icon">

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700" rel="stylesheet">

  <!-- Bootstrap CSS File -->
  <link href="lib/bootstrap/css/bootstrap.min.css" rel="stylesheet">

  <!-- Libraries CSS Files -->
  <link href="lib/font-awesome/css/font-awesome.min.css" rel="stylesheet">
  <link href="lib/animate/animate.min.css" rel="stylesheet">
  <link href="lib/ionicons/css/ionicons.min.css" rel="stylesheet">
  <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

  <!-- Main Stylesheet File -->
  <link href="css/style.css" rel="stylesheet">

  <!-- =======================================================
    Theme Name: EstateAgency
    Theme URL: https://bootstrapmade.com/real-estate-agency-bootstrap-template/
    Author: BootstrapMade.com
    License: https://bootstrapmade.com/license/
  ======================================================= -->
</head>
<body>
       <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
  <!--/ Form Search End /-->

  <!--/ Nav Star /-->
    <header>
         <!-- header inner -->
         <div class="header">
            <div class="container-fluid">
               <div class="row">
                  <div class="col-xl-3 col-lg-3 col-md-3 col-sm-3 col logo_section">
                     <div class="full">
                        <div class="center-desk">
                           <div class="logo">
                             <!-- <a href="index.html"><img src="images/logo.png" alt="#" /></a>-->
                           </div>
                        </div>
                     </div>
                  </div>
                  <div class="col-xl-9 col-lg-9 col-md-9 col-sm-9">
                     <nav class="navigation navbar navbar-expand-md navbar-dark ">
                        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarsExample04" aria-controls="navbarsExample04" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarsExample04">
                           <ul class="navbar-nav mr-auto">
                              <li class="nav-item active">
                                 <a class="nav-link" href="index.jsp">HOME</a>
                              </li>
                               <li class="nav-item"><a href=""class="dropdown-toggle" data-toggle="dropdown">APPROVAL<i class="fa fa-angle-down"></i></a>
                                    <ul class="dropdown-menu">
                                        <li><a href="USER_req.jsp">USER APPROVAL</a></li> 
                                          <li><a href="hotel_req.jsp">HOTEL APPROVAL</a></li>            
                                      
                                        <li><a href="ORPHANAGE_req.jsp">ORPHANAGE APPROVAL</a></li>
                                    </ul>

                                </li>
                               <li class="nav-item active">
                                 <a class="nav-link" href="index.jsp">LOGOUT</a>
                              </li>
                             
                           </ul>
                        </div>
                     </nav>
                  </div>
               </div>
            </div>
         </div>
      </header>
        <br>
        <br>
        
        <center> <font face="Georgia" color=""> <h1>FOOD WASTAGES MANAGEMENT</h1></font> <br><br>
         
  <!--/ Carousel Star /-->
  <div style="margin-top:15%;" class="container">
              <div class="row">
                  <div class="col-3"></div>
                <section class="stats-count py-lg-4 py-md-3 py-sm-3 py-3">
    <div class="container-fluid py-lg-5 py-md-4 py-sm-4 py-3">
        <center><h3>ADMIN VERIFICATION</h3></center>
        <br>
        <br>
       <table border="1" align="center">
           <tr>
               <td>PROFILE PICTURE</td>
               <td>USER NAME</td>
               <td>MAIL ID</td>
               <td>MOBILE NO</td>
               <td>ADDRESS</td>
                <td>DOB</td>
               <td>STATUS</td>
               <td>ACCEPT</td>
               </tr>
               <%
                   DbConnection db1=new  DbConnection();
                   String query="select * from donar_reg where sts='NO'";
                   ResultSet rs=db1.Select(query);
                   while(rs.next())
                   {
               %>

        <tr>
            <td><img src="servlet_6.jsp?name=<%=rs.getInt("s_no")%> " style="width: 250px; height: 180px;"></td> 
            <td><%=rs.getString("fname")%></td>
            <td><%=rs.getString("Mailid")%></td>
            <td><%=rs.getString("num")%></td>
            <td><%=rs.getString("add")%></td>
             <td><%=rs.getString("inputDate")%></td>
            <td><%=rs.getString("sts")%></td>
            <td><a href="request1.jsp?fname=<%=rs.getString("fname")%>">Approved</a>/<a href="request4.jsp?fname=<%=rs.getString("fname")%>">Rejected</a></td>

        </tr>
           <%
                   }
           %>
       </table>
      <br>
      <br>
      <br>
      <br>
      <br>
    </div>
  </section>
              </div>
            </div>
  
        
  <!-- JavaScript Libraries -->
  <script src="lib/jquery/jquery.min.js"></script>
  <script src="lib/jquery/jquery-migrate.min.js"></script>
  <script src="lib/popper/popper.min.js"></script>
  <script src="lib/bootstrap/js/bootstrap.min.js"></script>
  <script src="lib/easing/easing.min.js"></script>
  <script src="lib/owlcarousel/owl.carousel.min.js"></script>
  <script src="lib/scrollreveal/scrollreveal.min.js"></script>
  <!-- Contact Form JavaScript File -->
  <script src="contactform/contactform.js"></script>

  <!-- Template Main Javascript File -->
  <script src="js/main.js"></script>

</body>
</html>
