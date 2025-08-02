<%@ page import="java.sql.*" %>
<%@ page import="Database.DatabaseConnection" %>

<%
    int totalCandidates = 0;
    int totalVoters = 0;
    int totalVotes = 0;

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = DatabaseConnection.initializeDatabase();

        // Fetch total candidates
        ps = con.prepareStatement("SELECT COUNT(*) FROM candidate_requests");
        rs = ps.executeQuery();
        if (rs.next()) {
            totalCandidates = rs.getInt(1);
        }
        rs.close();
        ps.close();

        // Fetch total voters (corrected: removed user_type filter)
        ps = con.prepareStatement("SELECT COUNT(*) FROM userlogin");
        rs = ps.executeQuery();
        if (rs.next()) {
            totalVoters = rs.getInt(1);
        }
        rs.close();
        ps.close();

        // Fetch total votes
        ps = con.prepareStatement("SELECT COUNT(*) FROM votes");
        rs = ps.executeQuery();
        if (rs.next()) {
            totalVotes = rs.getInt(1);
        }
        rs.close();
        ps.close();

    } catch (SQLException e) {
        out.println("<script>alert('Database Error: " + e.getMessage().replace("'", "") + "'); window.location.href='adminDashboard.jsp';</script>");
    } finally {
        if (con != null) con.close();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">ADMIN DASHBOARD</h2>
        <div class="row mt-4">
            <div class="col-md-4">
                <div class="card text-center text-white bg-primary">
                    <div class="card-body">
                        <h3><%= totalCandidates %></h3>
                        <p>Total Candidates</p>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card text-center text-white bg-success">
                    <div class="card-body">
                        <h3><%= totalVoters %></h3>
                        <p>Total Voters</p>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card text-center text-white bg-danger">
                    <div class="card-body">
                        <h3><%= totalVotes %></h3>
                        <p>Total Votes</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-3">
            <a href="viewCandidates.jsp" class="btn btn-primary">View Candidates</a>
            <a href="viewVoters.jsp" class="btn btn-success">View Voters</a>
            <a href="viewResults.jsp" class="btn btn-danger">View Results</a>
            
        </div>
        <a href="adminLogin.jsp" class="btn btn-secondary">Back to Login</a>
    </div>
   
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
