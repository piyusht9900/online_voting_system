<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Candidate Requests</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">
    <h4 class="mt-4">Candidate Requests</h4>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Candidate ID</th>
                <th>Name</th>
                <th>Gender</th>
                <th>Age</th>
                <th>Mobile</th>
                <th>Party Name</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = null;
                PreparedStatement ps2 = null;
                ResultSet rs2 = null;

                try {
                    // Initialize Database Connection
                    con = DatabaseConnection.initializeDatabase();
                    ps2 = con.prepareStatement("SELECT * FROM candidate_requests");
                    rs2 = ps2.executeQuery();

                    while (rs2.next()) {
                        String candidateId = rs2.getString("candidate_id");
            %>
            <tr>
                <td><%= candidateId %></td>
                <td><%= rs2.getString("name") %></td>
                <td><%= rs2.getString("gender") %></td>
                <td><%= rs2.getInt("age") %></td>
                <td><%= rs2.getString("mobile") %></td>
                <td><%= rs2.getString("party_name") %></td>
                <td>
                    <% if (rs2.getString("status").equals("Approved")) { %>
                        <span class="badge bg-success">Approved</span>
                    <% } else if (rs2.getString("status").equals("Rejected")) { %>
                        <span class="badge bg-danger">Rejected</span>
                    <% } else { %>
                        <span class="badge bg-warning text-dark">Pending</span>
                    <% } %>
                </td>
                <td>
                    <% if (rs2.getString("status").equals("Pending")) { %>
                        <form action="AdminActions" method="post" style="display:inline;">
                            <input type="hidden" name="candidate_id" value="<%= candidateId %>">
                            <button type="submit" name="action" value="approve" class="btn btn-success btn-sm">Approve</button>
                        </form>
                        <form action="AdminActions" method="post" style="display:inline;">
                            <input type="hidden" name="candidate_id" value="<%= candidateId %>">
                            <button type="submit" name="action" value="reject" class="btn btn-danger btn-sm">Reject</button>
                        </form>
                    <% } else { %>
                       
                    <% } %>

                    <!-- Delete Button -->
                    <form action="AdminActions" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this candidate?');">
                         <input type="hidden" name="candidate_id" value="<%= rs2.getString("candidate_id") %>">
                         <button type="submit" name="action" value="delete" class="btn btn-danger btn-sm">Delete</button>
                    </form>

                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs2 != null) try { rs2.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (ps2 != null) try { ps2.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (con != null) try { con.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            %>
        </tbody>
    </table>
    <a href="adminDashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
</div>

</body>
</html>
