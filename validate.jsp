<%@ page import="java.sql.*" %>

    <% String username=request.getParameter("username"); String password=request.getParameter("password"); try {
        Class.forName("com.mysql.jdbc.Driver"); Connection
        con=DriverManager.getConnection( "jdbc:mysql://localhost:3306/ise" , "root" ,"4532"); Statement
        stmt=con.createStatement(); String q="select * from student where username='" +username+ "' and password='"
        +password+"'"; ResultSet rs=stmt.executeQuery(q); if(rs.next()) { session.setAttribute( "name" ,
        rs.getString("name")); response.sendRedirect( "welcome.jsp" ); } else {
        out.println( "Invalid Username or Password" ); } con.close(); } catch(Exception e) { out.println(e); } %>