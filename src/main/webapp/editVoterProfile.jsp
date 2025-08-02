<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Voter Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<% 
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<% if ("1".equals(success)) { %>
    <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
        Voter profile updated successfully!
        <button type="submit" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } else if ("1".equals(error)) { %>
    <div class="alert alert-danger alert-dismissible fade show text-center" role="alert">
        Failed to update profile. Please try again.
        <button type="submit" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<div class="container mt-5">
    <h2 class="text-center mb-4">Edit Voter Profile</h2>

    <%
        String voterId = request.getParameter("voter_id"); // Get the voter_id passed in the URL parameter
        String name = "", uname = "", pass = "";
        int age = 0;

        // If voter_id is not null, fetch the voter's current profile data from the database
        if (voterId != null) {
            try {
                // Establish database connection
                Connection con = DatabaseConnection.initializeDatabase();
                PreparedStatement pst = con.prepareStatement("SELECT name, uname, pass, age FROM userLogin WHERE voter_id = ?");
                pst.setString(1, voterId); // Set the voter_id parameter in the query
                ResultSet rs = pst.executeQuery();

                // If data is found for the given voter_id, retrieve the details
                if (rs.next()) {
                    name = rs.getString("name");
                    uname = rs.getString("uname");
                    pass = rs.getString("pass");
                    age = rs.getInt("age");
                }

                rs.close();
                pst.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace(); // Handle any SQL or connection exceptions
            }
        }
    %>

    <!-- Profile Edit Form -->
    <form action="UpdateVoterProfileServlet" method="post">
        <!-- Hidden field to pass the voter_id to the servlet -->
        <input type="hidden" name="voter_id" value="<%= voterId %>">

        <div class="mb-3">
            <label class="form-label">Voter ID</label>
            <input type="text" class="form-control" value="<%= voterId %>" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="name" class="form-control" value="<%= name %>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="uname" class="form-control" value="<%= uname %>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="pass" class="form-control" value="<%= pass %>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Age</label>
            <input type="number" name="age" class="form-control" value="<%= age %>" required>
        </div>

        <!-- Submit Button to Update the Profile -->
        <button type="submit" class="btn btn-primary">Update Profile</button>
        <a href="viewVoters.jsp" class="btn btn-secondary">Back to Voter List</a>
    </form>
</div>

<!-- Bootstrap JS for alert dismiss -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
