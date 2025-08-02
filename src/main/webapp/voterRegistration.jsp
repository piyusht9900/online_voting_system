<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Voter Registration</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: url('<%= request.getContextPath() %>/images/background.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }
        .navbar {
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
        .container {
            max-width: 500px;
            background: rgba(0, 0, 0, 0.6);
            padding: 20px;
            border-radius: 10px;
            margin-top: 50px;
        }
        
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

    <script>
        function generateVoterID() {
            let randomNumber = Math.floor(10000 + Math.random() * 90000);
            document.getElementById("voter_id").value = "ANR" + randomNumber;
        }

        function validateForm() {
            let voterId = document.getElementById("voter_id").value;
            let name = document.getElementById("name").value.trim();
            let uname = document.getElementById("uname").value.trim();
            let pass = document.getElementById("pass").value;
            let confirmPassword = document.getElementById("confirmPassword").value;
            let ageStr = document.getElementById("age").value.trim();

            let pattern = /^ANR\d{5}$/;
            if (!pattern.test(voterId)) {
                alert("Voter ID must start with 'ANR' and be followed by exactly 5 digits (Example: ANR12345).");
                return false;
            }

            if (name === "" || uname === "" || pass === "" || confirmPassword === "" || ageStr === "") {
                alert("All fields are required!");
                return false;
            }

            let age = parseInt(ageStr);
            if (isNaN(age) || age <= 0) {
                alert("Please enter a valid positive age.");
                return false;
            }

            if (age < 18) {
                alert("You must be at least 18 years old to register.");
                return false;
            }

            if (pass !== confirmPassword) {
                alert("Passwords do not match. Please re-enter the password.");
                return false;
            }

            return true;
        }

        window.onload = generateVoterID; 
    </script>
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

<div class="container mt-5 pt-5">
    <h2 class="text-center">Voter Registration</h2>
    <form action="UserRegistration" method="post" onsubmit="return validateForm()">
        
        <div class="mb-3">
            <label for="voter_id" class="form-label">Voter ID</label>
            <input type="text" class="form-control" id="voter_id" name="voter_id" readonly>
        </div>
        <div class="mb-3">
            <label for="name" class="form-label">Full Name</label>
            <input type="text" class="form-control" id="name" name="name" required>
        </div>
        <div class="mb-3">
            <label for="uname" class="form-label">Username</label>
            <input type="text" class="form-control" id="uname" name="uname" required>
        </div>
        <div class="mb-3">
            <label for="pass" class="form-label">Password</label>
            <input type="password" class="form-control" id="pass" name="pass" required>
        </div>
        <div class="mb-3">
            <label for="confirmPassword" class="form-label">Re-enter Password</label>
            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
        </div>
        <div class="mb-3">
            <label for="age" class="form-label">Age</label>
            <input type="number" class="form-control" id="age" name="age" required>
        </div>
        <button type="submit" class="btn btn-warning w-100">Register</button>
    </form>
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