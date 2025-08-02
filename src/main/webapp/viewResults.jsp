<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Election Results</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">Election Results</h2>
        <table class="table table-bordered mt-3">
            <thead class="table-dark">
                <tr>
                    <th>Candidate ID</th>
                    <th>Name</th>
                    <th>Party</th>
                    <th>Total Votes</th>
                    <th>Result</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection con = DatabaseConnection.initializeDatabase();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM candidate_requests WHERE status='Approved' ORDER BY vote_count DESC");
                    ResultSet rs = ps.executeQuery();
                    boolean isWinner = true;
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getString("candidate_id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("party_name") %></td>
                    <td><%= rs.getInt("vote_count") %></td>
                    <td><strong style="color: <%= isWinner ? "green" : "red" %>"><%= isWinner ? "Win" : "Lose" %></strong></td>
                </tr>
                <%
                        isWinner = false; // Only the first (highest vote) candidate is marked as Winner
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