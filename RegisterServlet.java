import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class RegisterServlet extends HttpServlet
{
    public void doPost(HttpServletRequest request,
                       HttpServletResponse response)
            throws ServletException, IOException
    {
        PrintWriter out = response.getWriter();

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("TEST VERSION");
            Connection con =
            DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ise",
            "root",
            "4532");

            Statement stmt =
            con.createStatement();

            String q =
            "insert into student values('"
            + id + "','"
            + name + "','"
            + username + "','"
            + password + "')";

            stmt.executeUpdate(q);

            response.sendRedirect("login.jsp");

            con.close();
        }
        catch(Exception e)
        {
            out.println(e);
        }
    }
}