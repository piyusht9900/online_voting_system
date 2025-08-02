<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background: url('images/background.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }
        .container {
            max-width: 700px;
            background: rgba(0, 0, 0, 0.6);
            padding: 20px;
            border-radius: 10px;
            margin-top: 50px;
        }
        .vote-btn {
            width: 100%;
        }
    </style>
    
     <audio id="evmSound" src="images/beep.mp3" preload="auto"></audio>
     
    <script>
        function playEvmSound() {
            document.getElementById("evmSound").play();
            
           
        }
    </script>
</head>
<body>

<div class="container">
    <h2 class="text-center">Welcome, Voter!</h2>
    <p class="text-center">You are now logged in to the Online Voting System.</p>

    <%
        HttpSession session1 = request.getSession();
        String username = (String) session1.getAttribute("uname"); // Fetch logged-in username
        String voterId = null; // Placeholder for voter_id
        
        

        Connection con = DatabaseConnection.initializeDatabase();

        if (username != null) {
            // Retrieve voter_id from the database based on username
            PreparedStatement getVoterId = con.prepareStatement("SELECT voter_id FROM userLogin WHERE voter_id = ?");
            getVoterId.setString(1, username);
            ResultSet voterResult = getVoterId.executeQuery();
            if (voterResult.next()) {
                voterId = voterResult.getString("voter_id");
            }
            voterResult.close();
            getVoterId.close();
        }
    %>

    <!-- Display Voter ID -->
    <h2 class="text-center mt-3">Welcome, <%= session.getAttribute("voter_id") %></h2>

    <h4 class="mt-4">Give Your Vote</h4>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr> 
                <th>Candidate ID</th>
                <th>Candidate Name</th>
                <th>Party</th>
                <th>Vote</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (voterId == null) {
                    // Check if the voter has already voted
                    PreparedStatement checkVote = con.prepareStatement("SELECT * FROM votes WHERE voter_id = ?");
                    checkVote.setString(1, voterId);
                    ResultSet rsVote = checkVote.executeQuery();
                    boolean hasVoted = rsVote.next();
                    rsVote.close();
                    checkVote.close();

                    // Retrieve candidates
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM candidate_requests WHERE status = 'Approved'");
                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("candidate_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("party_name") %></td>
                <td>
                    <% if (!hasVoted) { %>
                        <form action="VoteServlet" method="post">
                            <input type="hidden" name="voter_id" value="<%= voterId %>">
                            <input type="hidden" name="candidate_id" value="<%= rs.getString("candidate_id") %>">
                            <button type="submit" class="btn btn-warning vote-btn" onclick="playEvmSound()">Vote</button>
                        </form>
                    <% } else { %>
                        <span class="badge bg-success">Vote Cast</span>
                    <% } %>
                </td>
            </tr>
            <%
                    }
                    rs.close();
                    ps.close();
                }
                con.close();
            %>
        </tbody>
    </table>

    <div class="d-grid gap-2">
        <a href="electionResults.jsp" class="btn btn-success">View Election Results</a>
         <a href="userProfile.jsp" class="btn btn-info">Profile</a> 
        <a href="index.jsp" class="btn btn-danger">Logout</a>
    </div>
</div>

</body>
</html>