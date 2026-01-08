package in.sp.backend;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/regForm")
public class Register extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/register";
    private static final String USER = "root";
    private static final String PASS = "root";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        String myname = req.getParameter("name");
        String myemail = req.getParameter("email");
        String mypass = req.getParameter("pass");
        String myphone=req.getParameter("mobile");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASS);

            String sql = "INSERT INTO registers(name, email, mobile, password) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, myname);
            ps.setString(2, myemail);
            ps.setString(3, myphone);
            ps.setString(4, mypass);

            int count = ps.executeUpdate();

            if (count > 0) {
                //out.print("<h3 style='color:green'>User Registered Successfully</h3>");
            	RequestDispatcher rd = req.getRequestDispatcher("welcome.jsp");
                rd.include(req, resp);
            } else {
               out.print("<h3 style='color:red'>User Registration Failed</h3>");
               RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
               rd.include(req, resp);
            }

            

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.print("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
