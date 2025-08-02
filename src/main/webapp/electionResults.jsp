<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Election Results</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background: url('images/background.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }
        .container {
            max-width: 900px;
            background: rgba(0, 0, 0, 0.6);
            padding: 20px;
            border-radius: 10px;
            margin-top: 50px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center">Election Results</h2>

    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Candidate ID</th>
                <th>Candidate Name</th>
                <th>Party</th>
                <th>Vote Count</th>
                <th>Result</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try {
                    con = DatabaseConnection.initializeDatabase();

                    // Query to get the candidates and their vote count
                    String query = "SELECT c.candidate_id, c.name, c.party_name, COUNT(v.candidate_id) AS vote_count "
                                 + "FROM candidate_requests c "
                                 + "LEFT JOIN votes v ON c.candidate_id = v.candidate_id "
                                 + "WHERE c.status = 'Approved' "
                                 + "GROUP BY c.candidate_id, c.name, c.party_name "
                                 + "ORDER BY vote_count DESC";
                    ps = con.prepareStatement(query);
                    rs = ps.executeQuery();

                    while (rs.next()) {
                        String candidateId = rs.getString("candidate_id");
                        String name = rs.getString("name");
                        String party = rs.getString("party_name");
                        int voteCount = rs.getInt("vote_count");
                        
                        // Check if the candidate is the winner (highest votes)
                        String result = "Lose";
                        if (voteCount == 0) {
                            result = "No Votes";
                        } else if (rs.isFirst()) {
                            result = "Win";
                        }
            %>
            <tr>
                <td><%= candidateId %></td>
                <td><%= name %></td>
                <td><%= party %></td>
                <td><%= voteCount %></td>
                <td><%= result %></td>
            </tr>
            <%
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (ps != null) ps.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
        </tbody>
    </table>

    <div class="d-grid gap-2">
        <a href="index.jsp" class="btn btn-danger">Back to Dashboard</a>
    </div>
</div>

</body>
</html>
