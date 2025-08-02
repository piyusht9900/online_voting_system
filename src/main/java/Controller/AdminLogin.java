package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();

        // Hardcoded admin credentials
        String adminUsername = "admin";
        String adminPassword = "admin";

        // Getting data from the form
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validation
        if (adminUsername.equals(username) && adminPassword.equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("adminUser", username);

            // Redirect to admin dashboard
            response.sendRedirect("adminDashboard.jsp");
        } else {
            pw.println("<script>alert('Invalid Username or Password!'); window.location='adminLogin.jsp';</script>");
        }
    }
}
