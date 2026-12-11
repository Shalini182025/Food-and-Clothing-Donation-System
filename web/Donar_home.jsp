<%-- 
    Document   : index
    Created on : 20-Nov-2023, 10:07:14
    Author     : Mathan
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
         <link rel="stylesheet" href="css/style.css">
         <link rel="stylesheet" href="css/bootstrap.min.css">
         <!--<link rel="stylesheet" href="css/responsive.css">-->
        <title>FOOD WASTAGES MANAGEMENT</title>
        <style>
body {
  background-image: url('Image/3.jpg');
  
}
        </style>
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
                                 <a class="nav-link" href="">HOME</a>
                              </li>
                              <li class="nav-item">
                                 <a class="nav-link" href="User.jsp">USER</a>
                              </li>
                             
                             
                              <li class="nav-item d_none">
                                 <a class="nav-link" href="Donar_reg.jsp">DONAR</a>
                              </li>
                              
                               <li class="nav-item">
                                 <a class="nav-link" href="orphanage_reg.jsp">ORPHANAGE</a>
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
        <br>
        <br>
        <br>
        <br>
        <br>
        <br>
        <center> <font face="Georgia" color=""> <h1>FOOD WASTAGES MANAGEMENT</h1></font> <br><br>
    </body>
</html>

