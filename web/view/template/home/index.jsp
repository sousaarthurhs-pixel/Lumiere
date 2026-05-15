<%@page import="java.time.LocalDate"%>
<%@page import="java.util.Locale"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    DateTimeFormatter formatadorDiaSemana = DateTimeFormatter
            .ofPattern("EEEE", new Locale("pt", "BR"));

    DateTimeFormatter formatadorMes = DateTimeFormatter
            .ofPattern("dd 'de' MMMM", new Locale("pt", "BR"));

%>
<!DOCTYPE html>
<html lang="pt-BR">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../css/pages/home/index.css" rel="stylesheet" type="text/css"/>
        <link rel="shortcut icon" href="../../image/global/icons/favicon.ico" type="image/x-icon">
        <title>Lumière</title>
    </head>

    <body>
        <nav>
            <div class="navbar">
                <button id="search-btn">
                    <img src="../../image/global/icons/search.svg" alt="Pesquisar">
                </button>

                <h1><a href="index.jsp">Lumière</a></h1>

                <a href="../account/index.jsp">
                    <img src="../../image/global/icons/account.svg" alt="Perfil">
                </a>
            </div>

            <div class="navbar__searchContainer" id="search-container">
                <div class="navbar__searchBox">
                    <input type="text" placeholder="Buscar filmes..." id="search-input" class="navbar__searchBox--input">
                    <button id="search-submit" class="navbar__searchBox--button">Pesquisar</button>
                </div>
            </div>
        </nav>

        <main>
            <div class="panel">
                <div class="panel__info">
                    <span class="panel__info--span"></span>
                    <h3 class="panel__info--title">Cinema Lumière</h3>
                    <p>Tudo que você precisa para aproveitar ao máximo o seu momento em família. Não perca nenhum lançamento da sua trilogia favorita. A sua satisfação é a nosso lema.</p>
                </div>
            </div>

            <div class="calendar">
                <div class="calendar__week">
                    <% for (int i = 0; i < 7; i++) {
                            LocalDate dataHoje = LocalDate.now();
                            dataHoje = dataHoje.plusDays(i);
                            String dataFormatadaDiaSemana = dataHoje.format(formatadorDiaSemana);
                            String dataFormatadaMes = dataHoje.format(formatadorMes);
                    %> 
                    <a href="" class="calendar__week--link" data-date="<%= dataHoje%>">
                        <span class="calendar__week--span"><%= dataFormatadaMes%></span>
                        <%= dataFormatadaDiaSemana%></a>
                        <%}%>

                </div>
            </div>
            <div id="no-sessions-message" style="display: none; text-align: center; margin: 20px 0;">
                <p>🍿 Nenhuma sessão disponível para este dia. Escolha outra data.</p>
            </div>

            <div class="movies">
                <%
                    ArrayList<Filme> lista = FilmeBD.lerFilmes();
                    for (Filme f : lista) {
                %>
                <div class="movies__card" data-filme-id="<%=f.getId()%>">
                    <img src="../../<%=f.getImg_poster()%>" alt="<%=f.getTitulo()%>" class="movies__card--image">
                    <div class="movies__info">
                        <p class="movies__info--type"><%=f.getGenero()%> - <%=f.getDuracao()%>m</p>
                        <h3 class="movies__info--title"><%=f.getTitulo()%></h3>
                        <p class="movies__info--description"><%=f.getDescricao()%></p>

                        <div class="movies__info--hours">
                        </div>

                        <div class="movies__info--button">
                            <a href="#" class="movies__info--buttonOutline open-modal" 
                               data-banner="../../<%= f.getImg_banner()%>" 
                               data-rating="<%= f.getClassificacao()%>"
                               data-score="<%= f.getAvaliacao()%>" 
                               data-trailer="<%=f.getTrailer()%>"
                               data-id="<%=f.getId()%>"
                               >
                                Mais informações
                            </a>
                        </div>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        </main>


        <footer>
        </footer>

        <div class="modal" id="modal">
            <div class="modal__content">
                <div class="modal__banner">
                    <img id="modal-banner-img" class="modal__banner--image" src="" alt="">
                    <button class="modal__banner--close" id="modal-close">&times;</button>
                </div>

                <div class="modal__body">
                    <div class="modal__header">
                        <h2 id="modal-title"></h2>
                        <div class="modal__meta">
                            <span class="age" id="modal-age"></span>
                            <span class="modal__header--score">
                                Avaliação
                                <span id="modal-score"></span>
                                /10
                            </span>
                        </div>
                    </div>

                    <p id="modal-description" class="modal__body--descriprion"></p>

                    <div class="modal__trailer">
                        <iframe id="modal-trailer"  class="modal__trailer--iframe" src="" frameborder="0" allowfullscreen>
                        </iframe>
                    </div>


                    <a href="../movie/index.jsp?id=" class="modal__body--buy" id="modal__body--buy">Comprar Ingresso</a>

                </div>

            </div>
        </div>
            <script src="../../js/global/calendar.js" type="text/javascript"></script>
        <script src="../../js/pages/home/modal.js" type="text/javascript"></script>
        <script src="../../js/pages/home/search.js" type="text/javascript"></script>
    </body>

</html>
