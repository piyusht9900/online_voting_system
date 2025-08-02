<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/a076d05399.js"></script> <!-- FontAwesome for Eye Icon -->
    <style>
        body {
            background-color: #f4f4f4;
            font-family: 'Arial', sans-serif;
        }
        .container {
            max-width: 600px;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            font-weight: bold;
            color: #333;
        }
        .form-control {
            border-radius: 5px;
            box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .btn-primary {
            background-color: #007bff;
            border: none;
            border-radius: 5px;
            padding: 10px 20px;
        }
        .btn-primary:hover {
            background-color: #0056b3;
        }
        .eye-icon {
            cursor: pointer;
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
        }
        .form-group {
            position: relative;
        }
        .readonly-input {
            background-color: #f5f5f5;
            cursor: not-allowed;
        }
    </style>

    <script>
        // Function to toggle the visibility of the password field
        function togglePassword() {
            var passwordField = document.getElementById("password");
            var eyeIcon = document.getElementById("eye-icon");
            
            // Toggle the password field visibility and icon change
            if (passwordField.type === "password") {
                passwordField.type = "text"; // Show password
                eyeIcon.classList.remove("fa-eye"); // Change icon to eye-slash
                eyeIcon.classList.add("fa-eye-slash");
            } else {
                passwordField.type = "password"; // Hide password
                eyeIcon.classList.remove("fa-eye-slash"); // Change icon to eye
                eyeIcon.classList.add("fa-eye");
            }
        }

        function showMessage(message) {
            alert(message);
        }
    </script>
</head>
<body>

<%
    // Check for success or error messages
    String success = request.getParameter("success");
    String error = request.getParameter("error");
    if ("1".equals(success)) {
%>
    <script> showMessage("Profile updated successfully!"); </script>
<% } else if ("1".equals(error)) { %>
    <script> showMessage("Error updating profile. Try again!"); </script>
<% } %>

<div class="container mt-5">
    <h2 class="text-center mb-4">Your Profile</h2>

    <%
        // The session object is implicitly available
        String voterId = (String) session.getAttribute("voter_id"); // Get voter_id from session
        String name = "", uname = "", pass = "";
        int age = 0;

        if (voterId != null) {
            try {
                // Fetch profile data from the database using voter_id as String
                Connection con = DatabaseConnection.initializeDatabase();
                PreparedStatement pst = con.prepareStatement("SELECT name, uname, pass, age FROM userLogin WHERE voter_id = ?");
                pst.setString(1, voterId);  // Use setString for String type voter_id
                ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    name = rs.getString("name");
                    uname = rs.getString("uname");
                    pass = rs.getString("pass");
                    age = rs.getInt("age");
                } else {
                    // Handle case where no data is found for the given voter_id
                    name = "";
                    uname = "";
                    pass = "";
                    age = 0;
                }

                rs.close();
                pst.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
                // If there is an error in fetching data, set empty fields
                name = "";
                uname = "";
                pass = "";
                age = 0;
            }
        } else {
            // If voter_id is not found in session, redirect to login page
            response.sendRedirect("voterLogin.jsp");
        }
    %>

    <form action="UpdateProfileServlet" method="post">
        <div class="mb-3">
            <label class="form-label">Voter ID</label>
            <!-- Display voter_id in a read-only input field -->
            <input type="text" class="form-control readonly-input" value="<%= voterId %>" readonly>
        </div>
        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="name" class="form-control" value="<%= name %>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="uname" class="form-control" value="<%= uname %>" required>
        </div>
        <div class="mb-3 form-group">
            <label class="form-label">Password</label>
            <input type="password" id="password" name="pass" class="form-control" value="<%= pass %>" required>
            <i id="eye-icon" class="fa fa-eye eye-icon" onclick="togglePassword()"></i> <!-- Eye Icon -->
        </div>
        <div class="mb-3">
            <label class="form-label">Age</label>
            <input type="number" name="age" class="form-control" value="<%= age %>" required>
        </div>
        <button type="submit" class="btn btn-primary">Update Profile</button>
        <a href="userDashboard.jsp" class="btn btn-secondary">Back</a>
    </form>
</div>

</body>
</html>
