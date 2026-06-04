<% String name=(String)session.getAttribute("name"); if(name==null) { response.sendRedirect( "login.jsp" ); } %>

    <html>

    <body>

        <h2>
            Welcome <%= name %>
        </h2>

    </body>

    </html>