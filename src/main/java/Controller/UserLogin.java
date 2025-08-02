package Controller;

import Database.DatabaseConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();

        // Fetch user input from login form
        String username = request.getParameter("uname");
        String password = request.getParameter("pass");

        try (Connection con = DatabaseConnection.initializeDatabase()) {

            // Get voter_id along with password
            String query = "SELECT voter_id, pass FROM userlogin WHERE uname = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, username);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) { // If username exists
                String storedPass = rs.getString("pass");
                String voterId = rs.getString("voter_id"); // Fetch voter_id

                if (storedPass.equals(password)) { // Password matches
                    // Store voter_id in session
                    HttpSession session = request.getSession();
                    session.setAttribute("voter_id", voterId);

                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Login Successful..!');");
                    pw.println("window.location.href = \"userDashboard.jsp\";");
                    pw.println("</script>");
                } else {
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Incorrect Password..!');");
                    pw.println("window.location.href = \"voterLogin.jsp\";");
                    pw.println("</script>");
                }
            } else {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Username does not exist..!');");
                pw.println("window.location.href = \"voterLogin.jsp\";");
                pw.println("</script>");
            }

            rs.close();
            pst.close();
        } catch (Exception e) {
            e.printStackTrace();
            pw.println("<script type=\"text/javascript\">");
            pw.println("alert('Database connection error. Please try again later.');");
            pw.println("window.location.href = \"voterLogin.jsp\";");
            pw.println("</script>");
        }
    }
}
