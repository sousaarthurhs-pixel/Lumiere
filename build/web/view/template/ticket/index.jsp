<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="java.util.ArrayList"%>
<%@page import="persistencia.AssentoBD"%>
<%@page import="dominio.Assento"%>
<%@page import="persistencia.SalaBD"%>
<%@page import="dominio.Sala"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>
<%@page import="dominio.Usuario"%>


<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null) {
        response.sendRedirect("../login/index.jsp");
        return;
    } else if (usuario.getTypeUser() == 1) {
        response.sendRedirect("../admin/index.jsp");
    }

    int sessaoId = Integer.parseInt(request.getParameter("sessaoId"));
    int userId = Integer.parseInt(request.getParameter("userId"));
    int salaId = Integer.parseInt(request.getParameter("salaId"));

    Sessao sessao = SessaoBD.buscarSessao(sessaoId);
    Sala sala = SalaBD.buscarSala(salaId);
    Filme filme = FilmeBD.buscarFilme(sessao.getFilme_id());

    ArrayList<Assento> assentos = AssentoBD.buscarAssentos(sessaoId, userId, salaId);
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../css/pages/ticket/index.css" rel="stylesheet" type="text/css"/>
        <link rel="shortcut icon" href="../../image/global/icons/favicon.ico" type="image/x-icon">
        <title>Lumière</title>
    </head>
    <body>
        <main  class="main-login-singin">
            <div id="ticket" class="ticket">
                <div class="login-singin__header">
                    <a href="../home/index.jsp" class="login--link">
                        <h1>Lumière</h1>
                    </a>
                </div>

                <div class="ticket__body">

                    <div class="ticket__info">
                        <div class="ticket__label">Cliente</div>
                        <div class="ticket__value"><%= usuario.getNome()%></div>
                    </div>

                    <div class="ticket__info">
                        <div class="ticket__label">Filme</div>
                        <div class="ticket__value"><%= filme.getTitulo()%></div>
                    </div>

                    <div class="ticket__info">
                        <div class="ticket__label">Sala</div>
                        <div class="ticket__value"><%= sala.getNome()%></div>
                    </div>

                    <div class="ticket__info">
                        <div class="ticket__label">Horário</div>
                        <div class="ticket__value"><%= sessao.getHora()%></div>
                    </div>

                    <div class="ticket__info">
                        <div class="ticket__label">Assentos</div>

                        <div class="ticket__value">

                            <% if (assentos != null && !assentos.isEmpty()) { %>

                            <% for (Assento a : assentos) {%>

                            <div>
                                Fileira: <%= a.getFileira()%> |
                                Coluna: <%= a.getColuna()%>
                            </div>

                            <% } %>

                            <% } else { %>

                            <div>Nenhum assento encontrado</div>

                            <% }%>

                        </div>
                    </div>

                </div>

                <div class="ticket__btn">
                    <button onclick="gerarPDF()" class="btn-enter">
                        Baixar PDF
                    </button>
                </div>
            </div>
        </main>

        <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
        <script src="../../js/pages/ticket/gerarPDF.js" type="text/javascript"></script>
    </body>
</html>


