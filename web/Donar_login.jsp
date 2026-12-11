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
   <script>
            function Hide()
            {
                document.getElementById("test").style.display = "none";
            }
        </script>   

        <script>
            function Selection_Process()
            {

                var match1 = document.getElementById("ques").value;
                if (match1.match("4.Others"))
                {
                    var qstn = prompt("Please Enter Security Question", "Enter Here");
                    if (qstn != null)
                    {


                        document.getElementById("other1").value = qstn + "?";
                        document.getElementById("test").style.display = "block";

                    }
                }
                else
                {
                    document.getElementById("test").style.display = "none";
                }

            }
        </script> 
</head>
<body>
    <%--  String ses=(String)session.getAttribute("umail");
        if(ses!=null){
    --%>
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
                                 <a class="nav-link" href="index.jsp">HOME</a>
                              </li>
                              <li class="nav-item">
                                 <a class="nav-link" href="Donar_reg.jsp">DONAR</a>
                              </li>
                             
                             
                              <li class="nav-item d_none">
                                 <a class="nav-link" href="Donar_login.jsp">DONAR LOGIN</a>
                              </li>
                              
                               <li class="nav-item">
                                 <a class="nav-link" href="Admin.jsp">ADMIN</a>
                              </li>
                              
                             
                           </ul>
                        </div>
                     </nav>
                  </div>
               </div>
            </div>
         </div>
      </header>
      
  <!--/ Nav End /-->

  <!--/ Carousel Star /-->
  <div style="margin-top:15%;" class="container">
              <div class="row">
                  <div class="col-3"></div>
                <div id="reg" class="col-lg-6">
                      <form class="card-header-d" action="login1" method="post">
                          
                            <center> <br>  <br><br> <h2><font face="Georgia" color="#0C6E69">DONAR LOGIN PAGE</font></h2> <br><br>
                                  <br><table border="5">
                                          
                    <tr><td> <font face="Georgia" color="Black"> DONAR NAME :</td><td><input type="text" value="" id="fName" name="fname"></td></tr>
                    <tr></tr><tr></tr>
                    <tr><td><font face="Georgia" color="Black">PASSWORD :</td><td><input type="password" value="" id="Pass" name="Pass"></td></tr>
                
                    </table>
                                      <br><br>
                                      <input type="submit" value="LOGIN"></center>
                    </form>
                </div>
              </div>
              </div>
  <br>
<center>
                    NEW USER CLICK HERE TO <a href="Donar_reg.jsp">DONAR REGISTER</a>
</center>
<br>
  <!-- Java Script Libraries -->
  <script src="lib/jquery/jquery.min.js"></script>
  <script src="lib/jquery/jquery-migrate.min.js"></script>
  <script src="lib/popper/popper.min.js"></script>
  <script src="lib/bootstrap/js/bootstrap.min.js"></script>
  <script src="lib/easing/easing.min.js"></script>
  <script src="lib/owlcarousel/owl.carousel.min.js"></script>
  <script src="lib/scrollreveal/scrollreveal.min.js"></script>
  <!-- Contact Form Java Script File -->
  <script src="contactform/contactform.js"></script>

  <!-- Template Main Java script File -->
  <script src="js/main.js"></script>

</body>
</html>
