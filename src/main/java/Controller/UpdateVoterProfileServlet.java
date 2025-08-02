package Controller;

import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateVoterProfileServlet")
public class UpdateVoterProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get voter_id from the form parameter (not from session!)
        String voterId = request.getParameter("voter_id");

        if (voterId == null || voterId.trim().isEmpty()) {
            response.sendRedirect("editVoterProfile.jsp?error=1");
            return;
        }

        // Get updated values from the form
        String updatedName = request.getParameter("name");
        String updatedUname = request.getParameter("uname");
        String updatedPass = request.getParameter("pass");
        int updatedAge = Integer.parseInt(request.getParameter("age"));

        try (Connection con = DatabaseConnection.initializeDatabase()) {
            // Update query using voter_id
            String sql = "UPDATE userLogin SET name = ?, uname = ?, pass = ?, age = ? WHERE voter_id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, updatedName);
            pst.setString(2, updatedUname);
            pst.setString(3, updatedPass);
            pst.setInt(4, updatedAge);
            pst.setString(5, voterId);

            int rowsUpdated = pst.executeUpdate();

            if (rowsUpdated > 0) {
                // Success
                response.sendRedirect("editVoterProfile.jsp?voter_id=" + voterId + "&success=1");
            } else {
                // No update (possibly invalid voter_id)
                response.sendRedirect("editVoterProfile.jsp?voter_id=" + voterId + "&error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("editVoterProfile.jsp?voter_id=" + voterId + "&error=1");
        }
    }
}
