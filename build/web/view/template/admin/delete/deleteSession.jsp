<%@page import="persistencia.SessaoBD"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    SessaoBD.excluirSessao(id);

    response.sendRedirect("../index.jsp");
%>