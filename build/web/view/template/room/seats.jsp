<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="java.util.List"%>
<%@page import="persistencia.SalaBD"%>
<%@page import="dominio.Sala"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>

<%
    int sessaoId = Integer.parseInt(request.getParameter("id"));

    Sessao sessao = SessaoBD.buscarSessao(sessaoId);

    Sala sala = SalaBD.buscarSala(sessao.getSala_id());
    Filme filme = FilmeBD.buscarFilme(sessao.getFilme_id());

    List<String> ocupados = SalaBD.buscarAssentosOcupados(sessaoId);
    request.setAttribute("ocupados", ocupados);

    int qtdAdulto = Integer.parseInt(request.getParameter("qtdAdulto"));
    int qtdMeia = Integer.parseInt(request.getParameter("qtdMeia"));

    int maxIngressos = qtdAdulto + qtdMeia;
%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sessão</title>
        <link rel="shortcut icon" href="../../image/global/icons/favicon.ico" type="image/x-icon">
        <link href="../../css/pages/room/index.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <nav>
            <div class="navbar">
                <a href="../home/index.jsp">
                    <img src="../../image/global/icons/left.svg" alt="Perfil">
                </a>

                <h1>
                    <a href="../home/index.jsp">Lumière</a>
                </h1>

                <a href="../account/index.jsp">
                    <img src="../../image/global/icons/account.svg" alt="Perfil">
                </a>
            </div>
        </nav>

        <main data-linha="<%= sala.getTotal_linhas()%>" data-coluna="<%= sala.getTotal_linhas()%>">
            <div class="steps">
                <div class="steps--line"></div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/ticket.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img active-circle" src="../../image/global/icons/chair.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/money.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/final.svg">

                </div>

            </div>

            <div class="content">
                <div class="content__col-1">
                    <div class="screen">TELA</div>

                    <!-- Mapa de assentos -->
                    <div id="cinema"></div>

                    <!-- Resumo -->
                    <div class="resumo">
                        <p>Selecionados: <span id="selecionados">0</span></p>
                        <p>Total de ingressos: <span id="maxIngressos">0</span></p>

                        <form id="formCompra" action="reserva.jsp" method="POST">
                            <input type="hidden" name="sessao_id" value="<%= sessaoId%>">
                            <input type="hidden" name="qtdAdulto" value="<%= qtdAdulto%>">
                            <input type="hidden" name="qtdMeia" value="<%= qtdMeia%>">
                            <input type="hidden" name="assentos" id="assentosInput">
                        </form>

                        <button id="btnContinuar" class="btn-enter">Continuar</button>
                    </div>
                </div>

                <div class="content__col-2">
                    <div class="content__session1">
                        <img class="content__session1--img" src="../../<%=filme.getImg_poster()%>">
                        <div class="content__info">
                            <h3>Titulo</h3>
                            <span class="age"><%= filme.getClassificacao() %> anos</span>

                            <span><%= sessao.getData()%> <%= sessao.getHora() %></span>
                        </div>
                    </div>

                    <hr>

                    <div>
                        <span  id="qtdIngressos">0 Ingresso(s)</span>
                    </div>
                </div>
            </div>
        </main>

        <footer></footer>
        <script>
            const maxIngressos = <%= maxIngressos%>;

            const ocupados = [
            <%
                List<String> lista = (List<String>) request.getAttribute("ocupados");
                for (int i = 0; i < lista.size(); i++) {
                    out.print("\"" + lista.get(i) + "\"");
                    if (i < lista.size() - 1) {
                        out.print(",");
                    }
                }
            %>
            ];
        </script>
        <script src="../../js/pages/room/seats.js" type="text/javascript"></script>
    </body>
</html>
