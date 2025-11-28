<%
    session.invalidate(); // borra la sesión
    response.sendRedirect("login.jsp");
%>
