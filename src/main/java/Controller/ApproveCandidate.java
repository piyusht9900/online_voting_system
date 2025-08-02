package Controller;

import Database.DatabaseConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ApproveCandidate")
public class ApproveCandidate extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String candidateId = request.getParameter("candidate_id");
        String action = request.getParameter("action");

        if (candidateId == null || action == null) {
            response.sendRedirect("adminDashboard.jsp");
            return;
        }

        try (Connection con = DatabaseConnection.initializeDatabase()) {
            String updateQuery = "UPDATE candidate_requests SET status = ? WHERE candidate_id = ?";
            PreparedStatement pst = con.prepareStatement(updateQuery);

            if ("approve".equals(action)) {
                pst.setString(1, "Approved");
            } else {
                pst.setString(1, "Rejected");
            }

            pst.setString(2, candidateId);
            int updated = pst.executeUpdate();

            if (updated > 0) {
                response.getWriter().println("<script>alert('Candidate " + action + "d successfully!'); window.location='adminDashboard.jsp';</script>");
            } else {
                response.getWriter().println("<script>alert('Action failed. Try again.'); window.location='adminDashboard.jsp';</script>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<script>alert('Database error: " + e.getMessage() + "'); window.location='adminDashboard.jsp';</script>");
        }
    }
}
