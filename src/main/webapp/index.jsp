<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Voting System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        /* Background Styling */
        body {
            background: url('images/img2.png') no-repeat center center fixed;
            background-size: cover;
            color: white;
            padding-top: 80px; /* Prevents content from being hidden behind fixed navbar */
        }

        /* Navbar Styling */
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            background-color: #343a40;
            padding: 10px 20px;
        }
        .navbar-brand {
            font-size: 1.5rem;
            font-weight: bold;
            color: #f8f9fa !important;
        }
        .navbar-nav .nav-link {
            color: #f8f9fa !important;
            font-size: 1.1rem;
            padding: 10px 15px;
        }
        .navbar-nav .nav-link:hover {
            background-color: #495057;
            border-radius: 5px;
        }

        /* Hero Section */
        .hero-section {
            text-align: center;
            padding: 100px 20px;
            background: rgba(0, 0, 0, 0.5);
            border-radius: 10px;
        }
        .hero-section h1 {
            color: #ffcc00;
            font-weight: bold;
        }

        /* Cards Section */
        .cards-section {
            margin-top: 40px;
        }
        .card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 10px;
            overflow: hidden;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 4px 15px rgba(255, 255, 255, 0.3);
        }
        .card img {
            height: 200px;
            object-fit: cover;
        }
        .card-title {
            color: #343a40;
            font-weight: bold;
        }
        .card-text {
            color: #555;
        }

        /* Footer Styling */
        .footer {
            background: #222;
            padding: 30px 0;
            color: white;
            margin-top: 50px;
        }
        .footer h5 {
            font-weight: bold;
            margin-bottom: 15px;
            color: #ffcc00;
        }
        .footer ul {
            list-style: none;
            padding: 0;
        }
        .footer ul li {										
            margin-bottom: 10px;
        }
        .footer ul li a {
            color: #bbb;
            text-decoration: none;
            transition: 0.3s;
        }
        .footer ul li a:hover {
            color: #ffcc00;
        }
        .footer .social-icons a {
            font-size: 20px;
            margin-right: 10px;
            color: #bbb;
            transition: 0.3s;
        }
        .footer .social-icons a:hover {
            color: #ffcc00;
        }
    </style>
   
</head>
<body>

   <!-- Navigation Bar -->
   <nav class="navbar navbar-expand-lg navbar-dark">
       <div class="container-fluid">
           <a class="navbar-brand" href="#">Online Voting System</a>
           <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
               <span class="navbar-toggler-icon"></span>
           </button>
           <div class="collapse navbar-collapse" id="navbarNav">
               <ul class="navbar-nav ms-auto">
                   <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                   <li class="nav-item"><a class="nav-link active" href="voterRegistration.jsp">Voter Registration</a></li>
                   <li class="nav-item"><a class="nav-link" href="voterLogin.jsp">Voter Login</a></li>
                   <li class="nav-item"><a class="nav-link" href="candidateRegistration.jsp">Candidate Registration</a></li>
                   <li class="nav-item"><a class="nav-link" href="adminLogin.jsp">Admin Login</a></li>
                   <li class="nav-item"><a class="nav-link" href="electionDetails.jsp">Election Details</a></li>
               </ul>
           </div>
       </div>
   </nav>
    
   <!-- Page Content -->
   <div class="container mt-4">
       <div class="hero-section">
           <h1>Online Voting System</h1>
           <p>Electronic Voting Machine (also known as EVM) is voting using electronic means to either aid or take care of the chores of casting and counting votes.</p>
       </div>
   </div>

   <!-- Cards Section -->
   <div class="container cards-section">
       <div class="row">
           <div class="col-md-4">
               <div class="card">
                   <img src="images/img3.jpg" class="card-img-top" alt="Secure Voting">
                   <div class="card-body">
                       <h5 class="card-title">Secure & Transparent</h5>
                       <p class="card-text">Our online voting system ensures a secure and transparent election process with encryption.</p>
                   </div>
               </div>
           </div>
           <div class="col-md-4">
               <div class="card">
                   <img src="images/img1.jpg" class="card-img-top" alt="Easy Voting">
                   <div class="card-body">
                       <h5 class="card-title">Easy to Use</h5>
                       <p class="card-text">With a user-friendly interface, voters can easily cast their votes from anywhere with just a few clicks.</p>
                   </div>
               </div>
           </div>
           <div class="col-md-4">
               <div class="card">
                   <img src="images/logo.jpg" class="card-img-top" alt="Real-time Results">
                   <div class="card-body">
                       <h5 class="card-title">Real-time Results</h5>
                       <p class="card-text">Get instant election results as soon as the voting ends, ensuring a quick and reliable process.</p>
                   </div>
               </div>
           </div>
       </div>
   </div>

   <!-- Footer Section -->
   <footer class="footer">
       <div class="container text-center">
           <h5>Online Voting System</h5>
           <ul class="list-inline">
               <li class="list-inline-item"><a href="#">Privacy Policy</a></li>
               <li class="list-inline-item"><a href="#">Terms & Conditions</a></li>
               <li class="list-inline-item"><a href="#">Contact Us</a></li>
           </ul>
           <div class="social-icons">
               <a href="#"><i class="fab fa-facebook"></i></a>
               <a href="#"><i class="fab fa-twitter"></i></a>
               <a href="#"><i class="fab fa-instagram"></i></a>
           </div>
       </div>
   </footer>

   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
