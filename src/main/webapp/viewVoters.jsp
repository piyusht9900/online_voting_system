<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Voter List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">
    <h2 class="text-center">Voter List</h2>

    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Voter ID</th>
                <th>Name</th>
                <th>Username</th>
                <th>Password</th>
                <th>Age</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = DatabaseConnection.initializeDatabase();
                PreparedStatement ps = con.prepareStatement("SELECT voter_id, name, uname, pass, age FROM userlogin");
                ResultSet rs = ps.executeQuery();
                
                while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("voter_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("uname") %></td>
                <td><%= rs.getString("pass") %></td>
                <td><%= rs.getInt("age") %></td>
                <td>
                    <!-- Edit Button -->
                    <a href="editVoterProfile.jsp?voter_id=<%= rs.getString("voter_id") %>" class="btn btn-primary btn-sm">Edit</a>

                    <!-- Delete Button -->
                    <form action="AdminActions" method="post" onsubmit="return confirm('Are you sure you want to delete this voter?');" style="display:inline;">
                        <input type="hidden" name="voter_id" value="<%= rs.getString("voter_id") %>">
                        <input type="hidden" name="action" value="deleteVoter">
                        <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                    </form>
                </td>
            </tr>
            <%
                }
                rs.close();
                ps.close();
                con.close();
            %>
        </tbody>
    </table>

    <a href="adminDashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
</div>

</body>
</html>
