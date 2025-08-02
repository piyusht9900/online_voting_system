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

@WebServlet("/CandidateRegistration")
public class CandidateRegistration extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();

        // Fetch form data from JSP page
        String candidateId = request.getParameter("candidate_id");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String ageStr = request.getParameter("age");
        String mobile = request.getParameter("mobile");
        String partyName = request.getParameter("party_name");

        // Validate Age
        int age;
        try {
            age = Integer.parseInt(ageStr);
            if (age < 18) {
                pw.println("<script>alert('Candidate must be at least 18 years old.'); window.location='candidateRegistration.jsp';</script>");
                return;
            }
        } catch (NumberFormatException e) {
            pw.println("<script>alert('Invalid age. Please enter a valid number.'); window.location='candidateRegistration.jsp';</script>");
            return;
        }

        // Validate Mobile Number
        if (!mobile.matches("\\d{10}")) {
            pw.println("<script>alert('Invalid mobile number. Enter 10-digit number.'); window.location='candidateRegistration.jsp';</script>");
            return;
        }

        // Insert candidate request into database (Pending status)
        try (Connection con = DatabaseConnection.initializeDatabase()) {
            String sql = "INSERT INTO candidate_requests (candidate_id, name, gender, age, mobile, party_name, status) VALUES (?, ?, ?, ?, ?, ?, 'Pending')";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, candidateId);
            pst.setString(2, name);
            pst.setString(3, gender);
            pst.setInt(4, age);
            pst.setString(5, mobile);
            pst.setString(6, partyName);

            int result = pst.executeUpdate();

            if (result > 0) {
                pw.println("<script>alert('Request sent successfully! Pending admin approval.'); window.location='index.jsp';</script>");
            } else {
                pw.println("<script>alert('Registration failed. Try again.'); window.location='candidateRegistration.jsp';</script>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            pw.println("<script>alert('Database error: " + e.getMessage() + "'); window.location='candidateRegistration.jsp';</script>");
        }
    }
}
