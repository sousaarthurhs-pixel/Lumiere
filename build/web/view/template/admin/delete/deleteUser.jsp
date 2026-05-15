<%@page import="persistencia.UsuarioBD"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    UsuarioBD.excluirUsuario(id);

    response.sendRedirect("../index.jsp");
%>