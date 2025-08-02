package Controller;

import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get current session
        HttpSession session = request.getSession(false);
        String voterId = (String) session.getAttribute("voter_id");  // 'voter_id' from session (String)

        if (voterId == null) {
            response.sendRedirect("voterLogin.jsp");
            return;
        }

        // Get updated profile values from the form
        String updatedName = request.getParameter("name");
        String updatedUname = request.getParameter("uname");
        String updatedPass = request.getParameter("pass");
        int updatedAge = Integer.parseInt(request.getParameter("age"));

        try (Connection con = DatabaseConnection.initializeDatabase()) {
            // Prepare SQL update query (using voter_id instead of id)
            String sql = "UPDATE userLogin SET name = ?, uname = ?, pass = ?, age = ? WHERE voter_id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, updatedName);
            pst.setString(2, updatedUname);
            pst.setString(3, updatedPass);
            pst.setInt(4, updatedAge);
            pst.setString(5, voterId);  // Use the session's voter_id (String)

            // Execute update
            int rowsUpdated = pst.executeUpdate();

            if (rowsUpdated > 0) {
                // Update uname in session if changed
                session.setAttribute("uname", updatedUname);
                response.sendRedirect("userProfile.jsp?success=1");
            } else {
                response.sendRedirect("userProfile.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("userProfile.jsp?error=1");
        }
    }
}
