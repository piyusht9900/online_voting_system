package Controller;

import Database.DatabaseConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminActions")
public class AdminActions extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String candidateId = request.getParameter("candidate_id");
        String voterId = request.getParameter("voter_id");
        String action = request.getParameter("action");

        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();

        // Validate request parameters
        if ((candidateId == null || candidateId.isEmpty()) &&
            (voterId == null || voterId.isEmpty()) || 
            action == null || action.isEmpty()) {
            pw.println("<script>alert('Invalid request parameters.'); window.location='adminDashboard.jsp';</script>");
            return;
        }

        try (Connection con = DatabaseConnection.initializeDatabase()) {
            PreparedStatement pst = null;
            int result = 0;
            String successMsg = "";
            String redirectPage = "adminDashboard.jsp";

            // Handle candidate actions
            if ("approve".equals(action)) {
                String sql = "UPDATE candidate_requests SET status=? WHERE candidate_id=?";
                pst = con.prepareStatement(sql);
                pst.setString(1, "Approved");
                pst.setString(2, candidateId);
                successMsg = "Candidate Approved Successfully!";
                redirectPage = "viewCandidates.jsp";

            } else if ("reject".equals(action)) {
                String sql = "UPDATE candidate_requests SET status=? WHERE candidate_id=?";
                pst = con.prepareStatement(sql);
                pst.setString(1, "Rejected");
                pst.setString(2, candidateId);
                successMsg = "Candidate Rejected Successfully!";
                redirectPage = "viewCandidates.jsp";

            } else if ("delete".equals(action)) {
                // First delete associated votes
                String deleteVotesSql = "DELETE FROM votes WHERE candidate_id=?";
                PreparedStatement pstVotes = con.prepareStatement(deleteVotesSql);
                pstVotes.setString(1, candidateId);
                pstVotes.executeUpdate();
                pstVotes.close();

                // Then delete candidate
                String sql = "DELETE FROM candidate_requests WHERE candidate_id=?";
                pst = con.prepareStatement(sql);
                pst.setString(1, candidateId);
                successMsg = "Candidate Deleted Successfully!";
                redirectPage = "viewCandidates.jsp";

            } else if ("deleteVoter".equals(action)) {
                // First delete associated votes
                String deleteVotesSql = "DELETE FROM votes WHERE voter_id=?";
                PreparedStatement pstVotes = con.prepareStatement(deleteVotesSql);
                pstVotes.setString(1, voterId);
                pstVotes.executeUpdate();
                pstVotes.close();

                // Then delete voter
                String sql = "DELETE FROM userlogin WHERE voter_id=?";
                pst = con.prepareStatement(sql);
                pst.setString(1, voterId);
                successMsg = "Voter Deleted Successfully!";
                redirectPage = "viewVoters.jsp";
            }

            if (pst != null) {
                result = pst.executeUpdate();
                pst.close();
            }

            if (result > 0) {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('" + successMsg + "');");
                pw.println("window.location.href = '" + redirectPage + "';");
                pw.println("</script>");
            } else {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Action failed. Try again.');");
                pw.println("window.location.href = '" + redirectPage + "';");
                pw.println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            pw.println("<script type=\"text/javascript\">");
            pw.println("alert('Database error: " + e.getMessage().replace("'", "") + "');");
            pw.println("window.location.href = 'adminDashboard.jsp';");
            pw.println("</script>");
        }
    }
}
