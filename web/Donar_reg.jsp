
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>FOOD WASTAGES MANAGEMENT</title>
    </head>
   
    <body>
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
       
          <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
       <form action="Donar_register" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">
           <center> <font face="Georgia" color="#0C6E69"> <h2>DONAR REGISTER</h2></font> <br><br>
  <br><table border="5">
      <tr><td><font face="Georgia" color="black">DONAR NAME :</td><td><input type="text" value="" id="" name="fname"></td></tr>
      <tr><td><font face="Georgia" color="black">GENDER :</td><td><fieldset data-role="controlgroup">
        <input type="radio" name="Gen" id="male" value="male" checked>
        <label for="male">Male</label>
        <input type="radio" name="Gen" id="female" value="female">
        <label for="female">Female</label>
      </fieldset></td></tr>
      <tr><td><font face="Georgia" color="black">MAIL ID :</td><td><input type="text" value="" id="" name="Mailid"></td></tr>
      <tr><td><font face="Georgia" color="black">PASSWORD :</td><td><input type="password" value="" id="" name="Pass"></td></tr>
      <tr><td><font face="Georgia" color="black">DOB  :</td><td><input class="inputDate" value="" id="inputDate" name="inputDate"></td></tr>
      <tr><td><font face="Georgia" color="black">MOBILE NO  :</td><td><input type="text" value="" id="" name="num"></td></tr>
      <tr><td><font face="Georgia" color="black">ADDRESS  :</td><td><input type="text" value="" id="" name="add"></td></tr>
      <tr><td><font face="Georgia" color="black">PROFILE PICTURE  :</td><td><input type="file" value="" id="" name="img"></td></tr>
  </table>
 <br><br>
  <input type="submit" value="REGISTER"></center>
 
 
 </form>
    </body>
</html>
