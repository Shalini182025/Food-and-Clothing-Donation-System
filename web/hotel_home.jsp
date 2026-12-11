
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Waste Management - User Registration</title>
    
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
        body {
          
            color: #333;
            font-family: 'Arial', sans-serif;
        }
        /* Navbar */
        .navbar {
            background-color: #333;
        }
        .navbar-brand img {
            height: 50px;
        }
        .navbar-nav .nav-item .nav-link.active {
            background-color: #f0c14b;
            color: white; 
            font-weight: bold;
            border-radius: 5px;
        }
        .navbar-nav .nav-item {
    margin: 0 15px; /* More spacing between items */
}
         .navbar-dark .navbar-nav .nav-link{
    color:#fff;
}
        .navbar-nav .nav-item .nav-link {
            font-size: 1.2em;
        }
       
 
       
      
         .hero-section {
            height: 100vh;
            background: url('IMAGES/hotel1.jpg') no-repeat center center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            text-align: center;
            color: white;
            padding: 20px;
        }
          .hero-section h1 {
            font-size: 3rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }

        /* Button Styling */
        .cta-button {
            background-color: #ff6600;
            color: white;
            padding: 10px 20px;
            border: none;
            cursor: pointer;
            font-size: 18px;
            border-radius: 5px;
        }

        /* Registration Form */
        .registration-form {
            margin-top: 50px;
            padding: 30px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin-bottom: 8%;
        }
        .registration-form h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
        }
        /* Donation Process Section */
        .donation-process {
            padding: 50px 20px;
            background-color: #ffffff;
            margin-top: 50px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .donation-process h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
        }
        .donation-process img {
            max-width: 100%;
            border-radius: 8px;
            margin-bottom: 20px;
            transition: transform 0.3s ease-in-out;
        }
        .donation-process img:hover {
            transform: scale(1.05);
        }
        .donation-process .col-md-6 {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }
        .donation-process ul {
            list-style-type: none;
            padding: 0;
            text-align: left;
            margin-top: 30px;
        }
        .donation-process ul li {
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
            font-size: 1.1em;
        }
        /* FAQ Section */
        .faq-section {
            padding: 50px 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            margin-top: 50px;
        }
        .faq-section h2 {
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 30px;
        }
        .faq-section ul {
            list-style-type: none;
            padding: 0;
        }
        .faq-section ul li {
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
        }
        /* Footer */
     
    </style>
</head>
 
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="IMAGES/LOGO.jpg" alt="Logo"> Food Waste Mgmt
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item "><a class="nav-link active" href="hotel_home.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="hotelfood_upload.jsp">Food Upload</a></li>
                   
                    <li class="nav-item"><a class="nav-link" href="view_hotelreview.jsp">View Review</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
                 
        <div class="hero-section">
            <h1>CONNECT & CARE</h1>
            <p>Join us in reducing food wastage and promoting sustainable practices.</p>
            <button class="cta-button" onclick="displayAlert()">Get Started</button>
        </div>
    </div>
 <%
                String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>
    <!-- Donation Process Section -->
    <div class="container donation-process">
    <h2>How Your Food Donations Make a Difference</h2>
    <div class="row">
        <div class="col-md-6">
            <div class="card">
                <img src="IMAGES/hotel1.jpg" alt="Food Donation" class="card-img-top">
                <img src="IMAGES/hotel6.jpg" alt="Food Donation" class="card-img-top">
                <div class="card-body">
                    <p class="card-text">By donating surplus food, hotels help ensure that orphanages receive the nourishment they need to support children effectively.</p>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <ul>
                <li><strong>Fighting Hunger:</strong> Surplus food from hotels provides daily meals for children in orphanages.</li>
                <li><strong>Ensuring Nutrition:</strong> Donations deliver essential nutrients to improve children’s health.</li>
                <li><strong>Preventing Food Waste:</strong> Redirecting unused food from hotels to orphanages reduces wastage.</li>
                <li><strong>Encouraging Sustainability:</strong> Promoting a culture of sharing resources responsibly.</li>
                <li><strong>Fostering Community Support:</strong> Strengthening connections between hotels and orphanages through meaningful contributions.</li>
                <li><strong>Raising Awareness:</strong> Highlighting the importance of tackling food insecurity in our communities.</li>
                <li><strong>Building Hope:</strong> Empowering orphanages to focus on care and education by alleviating food concerns.</li>
                <li><strong>Lowering Environmental Impact:</strong> Decreasing methane emissions by repurposing surplus food.</li>
                <li><strong>Inspiring Change:</strong> Setting an example for others to contribute toward meaningful causes.</li>
                <li><strong>Creating Lasting Impact:</strong> Helping orphanages create a brighter future for children in need.</li>
            </ul>
        </div>
    </div>
</div>

    <div class="container faq-section">
    <h2>Frequently Asked Questions</h2>
    <ul>
        <li><strong>How can hotels donate food?</strong> Hotels can log into their accounts, upload details of surplus food, and arrange donations to nearby orphanages.</li>
        <li><strong>What types of food can hotels donate?</strong> Freshly prepared meals, safe-to-consume packaged items, and fresh produce are welcome donations.</li>
        <li><strong>Can donations be tracked?</strong> Yes, you can monitor how your food donations are distributed and used to support orphanages.</li>
        <li><strong>Why is food donation important?</strong> Hotel donations directly feed children, reduce waste, and create a positive impact in local communities.</li>
    </ul>
</div>

    <!-- JavaScript and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script>
        function displayAlert() {
            alert("You are getting started with Food Wastage Management. Thank you for joining!");
        }
    </script>
</body>
</html>
