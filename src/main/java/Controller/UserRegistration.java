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

@WebServlet("/UserRegistration")
public class UserRegistration extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();

        // Get form data from voterRegistration.jsp
        String voterID = request.getParameter("voter_id");
        String name = request.getParameter("name");
        String uname = request.getParameter("uname");
        String pass = request.getParameter("pass");
        String confirmPassword = request.getParameter("confirmPassword");
        String ageStr = request.getParameter("age");
        

        // Validate age input
        int age;
        try {
            age = Integer.parseInt(ageStr);
            if (age < 18) {
                pw.println("<script>alert('You must be at least 18 years old to register.'); window.location='voterRegistration.jsp';</script>");
                return;
            }
        } catch (NumberFormatException e) {
            pw.println("<script>alert('Invalid age. Please enter a valid number.'); window.location='voterRegistration.jsp';</script>");
            return;
        }

        // Validate password confirmation
        if (!pass.equals(confirmPassword)) {
            pw.println("<script>alert('Passwords do not match! Please try again.'); window.location='voterRegistration.jsp';</script>");
            return;
        }

        // Insert user data into database
        try (Connection con = DatabaseConnection.initializeDatabase()) {
            String sql = "INSERT INTO userlogin (voter_id, name, uname, pass, age) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, voterID);
            pst.setString(2, name);
            pst.setString(3, uname);
            pst.setString(4, pass);
            pst.setInt(5, age);  

            int i = pst.executeUpdate();

            if (i > 0) {
                pw.println("<script>alert('Registration Successful!'); window.location='index.jsp';</script>");
            } else {
                pw.println("<script>alert('Registration Failed. Please try again.'); window.location='voterRegistration.jsp';</script>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Fix: Escape JavaScript special characters
            String errorMessage = e.getMessage().replace("'", "\\'").replace("\"", "\\\"");
            pw.println("<script>");
            pw.println("alert('Error: " + errorMessage + "');");
            pw.println("window.location='voterRegistration.jsp';");
            pw.println("</script>");
        }
    }
}
