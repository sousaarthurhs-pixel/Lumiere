<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="java.util.List"%>
<%@page import="persistencia.SalaBD"%>
<%@page import="dominio.Sala"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>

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

        <main>
            <div class="steps">
                <div class="steps--line"></div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/ticket.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/chair.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/money.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img active-circle" src="../../image/global/icons/final.svg">

                </div>

            </div>

            <div class="content">
                <div class="success">
                    <h1 class="success--title">Obrigado pela preferencia!</h1>

                    <div class="success__center">
                        <img src="../../image/global/icons/check.svg" alt="alt" class="success__center--img"/>
                    </div>

                    <span class="success--span">Seu ingresso logo estará disponível no seu perfil!</span>

                    <div class="success__btn">
                        <a href="../home/index.jsp" class="btn-enter">Voltar ao início</a>
                    </div>
                </div>
            </div>
        </main>

        <footer></footer>

        <script src="../../js/pages/room/seats.js" type="text/javascript"></script>
    </body>
</html>
