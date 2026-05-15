<%@page import="persistencia.SessaoBD"%>
<%@page import="persistencia.FilmeBD"%>
<%@page import="persistencia.UsuarioBD"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dominio.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null || usuario.getTypeUser() == 0) {
        response.sendRedirect("../login/index.jsp");
        return;
    }
    
    int countMovie = FilmeBD.contagem();
    int countUser = UsuarioBD.contagem();
    int countSessao = SessaoBD.contagem();
%>

<div class="dashboard">
    <h2 class="dashboard--title">Visão Geral</h2>
    
    <div class="dashboard__list">
        <div class="dashboard__card">
            <div class="dashboard__card--header">
                <span class="material-symbols-outlined">movie</span>
                Filmes
            </div>
            
            <span class="dashboard__card--value" id="total-filmes"><%=countMovie%></span>
            <span class="dashboard__card--desc">Total de filmes cadastrados</span>
        </div>

        <div class="dashboard__card">
            <div class="dashboard__card--header">
                <span class="material-symbols-outlined">person</span>
                Usuários
            </div>
            
            <span class="dashboard__card--value" id="total-usuarios"><%=countUser%></span>
            <span class="dashboard__card--desc">Total de usuários cadastrados</span>
        </div>

        <div class="dashboard__card">
            <div class="dashboard__card--header">
                <span class="material-symbols-outlined">chair</span>
                Sessões
            </div>
            
            <span class="dashboard__card--value" id="total-sessoes"><%=countSessao%></span>
            <span class="dashboard__card--desc">Total de sessões disponíveis</span>
        </div>

    </div>

</div>
