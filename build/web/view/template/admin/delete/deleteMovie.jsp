<%@page import="persistencia.FilmeBD"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    FilmeBD.excluirFilme(id);

    response.sendRedirect("../index.jsp");
%>