<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Candidate Registration</title>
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
        function generateCandidateID() {
            let randomNum = Math.floor(10000 + Math.random() * 90000); // 5-digit random number
            document.getElementById("candidate_id").value = "CAN" + randomNum;
        }

        function validateCandidateForm() {
            let age = document.getElementById("age").value.trim();
            let mobile = document.getElementById("mobile").value.trim();
            let candidateID = document.getElementById("candidate_id").value.trim();

            // Validate Candidate ID format
            let idPattern = /^CAN\d{5}$/;
            if (!idPattern.test(candidateID)) {
                alert("Candidate ID must start with 'CAN' followed by 5 digits.");
                return false;
            }

            // Validate age
            if (isNaN(age) || age < 18) {
                alert("Candidate must be at least 18 years old.");
                return false;
            }

            // Validate 10-digit mobile number
            if (!/^\d{10}$/.test(mobile)) {
                alert("Please enter a valid 10-digit mobile number.");
                return false;
            }
            return true;
        }

        window.onload = generateCandidateID; // Generate Candidate ID on page load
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

<!-- Registration Form -->
<div class="container">
    <h2 class="text-center">Candidate Registration</h2>
    <form action="<%= request.getContextPath() %>/CandidateRegistration" method="post" onsubmit="return validateCandidateForm()">
        
        <div class="mb-3">
            <label class="form-label">Candidate Name</label>
            <input type="text" class="form-control" name="name" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Candidate ID</label>
            <input type="text" class="form-control" id="candidate_id" name="candidate_id" readonly required>
        </div>

        <div class="mb-3">
            <label class="form-label">Gender</label><br>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" value="Male" required>
                <label class="form-check-label">Male</label>
            </div>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" value="Female" required>
                <label class="form-check-label">Female</label>
            </div>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" value="Other" required>
                <label class="form-check-label">Other</label>
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Age</label>
            <input type="number" class="form-control" id="age" name="age" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Mobile No</label>
            <input type="text" class="form-control" id="mobile" name="mobile" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Candidate Party Name</label>
            <select class="form-control" name="party_name" required>
                <option value="">-- Select Party --</option>
                <option value="BJP">BJP – Bharatiya Janata Party</option>
                <option value="INC">INC – Indian National Congress</option>
                <option value="AAP">AAP – Aam Aadmi Party</option>
                <option value="TMC">TMC – All India Trinamool Congress</option>
                <option value="CPI(M)">CPI(M) – Communist Party of India (Marxist)</option>
            </select>
        </div>

        <button type="submit" class="btn btn-warning w-100">Send Request to Admin</button>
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
