<%@page import="java.util.Locale"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.time.LocalDate"%>
<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Filme filme = FilmeBD.buscarFilme(id);

    DateTimeFormatter formatadorDiaSemana = DateTimeFormatter
            .ofPattern("EEEE", new Locale("pt", "BR"));

    DateTimeFormatter formatadorMes = DateTimeFormatter
            .ofPattern("MMMM", new Locale("pt", "BR"));


%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title><%=filme.getTitulo()%></title>
        <link rel="shortcut icon" href="../../image/global/icons/favicon.ico" type="image/x-icon">
        <link href="../../css/pages/movie/index.css" rel="stylesheet" type="text/css"/>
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

        <main data-filme-id="<%= filme.getId()%>" >  
            <div class="banner">
                <img class="banner--image" src="../../<%= filme.getImg_banner()%>">
            </div>

            <div class="breadcrumb">

            </div>

            <div class="movieData">
                <img class="movieData--image" src="../../<%= filme.getImg_poster()%>">

                <div class="movieData__header">
                    <h1 class="movieData__header--title"><%=filme.getTitulo()%></h1>

                    <div class="movieData__meta">
                        <span class="movieData__header--age"><%= filme.getClassificacao()%> anos</span>
                        <span class="movieData__header--score"><%= filme.getAvaliacao()%>/10</span>
                    </div>

                    <div class="movieData__description">
                        <p class="movieData__description--text"><%= filme.getDescricao()%></p>
                    </div>

                    <div class="movieData__trailer">
                        <a class="movieData__trailer-link" href="<%= filme.getTrailer()%>">Assistir Trailer</a>
                    </div>
                </div>
            </div>

            <hr class="hr">

            <h2 class="week--title">Dias disponíveis</h2>
            <div class="calendar">
                <div class="calendar__week">

                    <% for (int i = 0; i < 7; i++) {
                            LocalDate dataHoje = LocalDate.now();
                            dataHoje = dataHoje.plusDays(i);
                            String dataFormatadaDiaSemana = dataHoje.format(formatadorDiaSemana);
                            String dataFormatadaMes = dataHoje.format(formatadorMes);
                    %> 
                    <a href="#" class="calendar__week--link" data-date="<%= dataHoje%>">
                        <span class="calendar__week--span"><%= dataFormatadaDiaSemana%></span>
                        <span class="calendar__week--span"><%= dataHoje.getDayOfMonth()%></span>
                        <span class="calendar__week--span"><%= dataFormatadaMes%></span>
                    </a>
                    <%}%>
                </div>
            </div>

            <hr class="hr">

            <div class="room">
                <h2 class="room--name">Sala VIP</h2>

                <div class="room__session">

                </div>
            </div>
        </main>
        <footer>
        </footer>

        <script src="../../js/pages/movie/week.js" type="text/javascript"></script>
    </body>
</html>
