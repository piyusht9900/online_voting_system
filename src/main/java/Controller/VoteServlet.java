package Controller;

import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/VoteServlet")
public class VoteServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String candidateId = request.getParameter("candidate_id");
        String voterId = (String) request.getSession().getAttribute("voter_id"); // Get voter_id from session

        if (candidateId == null || candidateId.isEmpty() || voterId == null || voterId.isEmpty()) {
            showAlert(out, "Invalid request. Please log in again.", "userLogin.jsp");
            return;
        }

        try (Connection con = DatabaseConnection.initializeDatabase()) {

            // Check if voter has already voted
            String checkVoteQuery = "SELECT * FROM votes WHERE voter_id = ?";
            try (PreparedStatement psCheckVote = con.prepareStatement(checkVoteQuery)) {
                psCheckVote.setString(1, voterId);
                ResultSet rs = psCheckVote.executeQuery();

                if (rs.next()) { // If voter already voted
                    showAlert(out, "You have already voted!", "userDashboard.jsp");
                    return;
                }
            }

            // Insert vote into votes table
            String voteQuery = "INSERT INTO votes (voter_id, candidate_id) VALUES (?, ?)";
            try (PreparedStatement psVote = con.prepareStatement(voteQuery)) {
                psVote.setString(1, voterId);
                psVote.setString(2, candidateId);
                psVote.executeUpdate();
            }

            // Increment the vote count in candidate_requests
            String incrementVoteQuery = "UPDATE candidate_requests SET vote_count = vote_count + 1 WHERE candidate_id = ?";
            try (PreparedStatement psUpdateVote = con.prepareStatement(incrementVoteQuery)) {
                psUpdateVote.setString(1, candidateId);
                int rowsUpdated = psUpdateVote.executeUpdate();

                if (rowsUpdated == 0) {
                    showAlert(out, "Candidate not found.", "userLogin.jsp");
                    return;
                }
            }

            // Show success alert and redirect
            showAlert(out, "Your vote has been recorded successfully!", "userDashboard.jsp");

        } catch (SQLException e) {
            System.out.println("SQL Error: " + e.getMessage());
            showAlert(out, "Database error. Please try again later.", "userLogin.jsp");
        } catch (Exception e) {
            System.out.println("Unexpected Error: " + e.getMessage());
            showAlert(out, "Unexpected error occurred.", "userLogin.jsp");
        }
    }

    // Method to display alert message and redirect
    private void showAlert(PrintWriter out, String message, String redirectPage) {
        out.println("<script type=\"text/javascript\">");
        out.println("alert('" + message + "');");
        out.println("window.location.href='" + redirectPage + "';");
        out.println("</script>");
        out.close();
    }
}