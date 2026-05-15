<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>
<%@page import="dominio.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%

    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null) {
        response.sendRedirect("../login/index.jsp");
        return;
    } else if (usuario.getTypeUser() == 1) {
        response.sendRedirect("../admin/index.jsp");
    }
    
    int id = Integer.parseInt(request.getParameter("id"));
    Sessao sessao = SessaoBD.buscarSessao(id);
    
    Filme filme = FilmeBD.buscarFilme(sessao.getFilme_id());
%>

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

        <main data-id="<%= id%>" data-value="<%= sessao.getPreco() %>">
            <div class="steps">
                <div class="steps--line"></div>
                <div class="steps__circle active-circle">
                    <img class="steps__circle--img" src="../../image/global/icons/ticket.svg">

                </div>
                <div class="steps__circle">
                    <img class="steps__circle--img" src="../../image/global/icons/chair.svg">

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
                    <h2>Escolha seus ingressos</h2>

                    <div class="ticket">
                        <table class="ticket__table">
                            <thead class="ticket__table--thead">
                                <tr>
                                    <td class="ticket__table--td">Ingresso</td>
                                    <td class="ticket__table--td">Quantidade</td>
                                </tr>
                            </thead>

                            <tbody class="ticket__table--tbody">
                                <tr>
                                    <td class="ticket__table--td">Adultos</td>
                                    <td class="ticket__table--td">
                                        <select  id="qtdAdulto" class="ticket__table--select">
                                            <option value="0" selected>0</option>
                                            <option value="1">1</option>
                                            <option value="2">2</option>
                                            <option value="3">3</option>
                                            <option value="4">4</option>
                                            <option value="5">5</option>
                                            <option value="6">6</option>
                                            <option value="7">7</option>
                                            <option value="8">8</option>
                                            <option value="9">9</option>
                                            <option value="10">10</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="ticket__table--td">Meia entrada</td>
                                    <td class="ticket__table--td">
                                        <select  id="qtdMeia" class="ticket__table--select">
                                            <option value="0" selected>0</option>
                                            <option value="1">1</option>
                                            <option value="2">2</option>
                                            <option value="3">3</option>
                                            <option value="4">4</option>
                                            <option value="5">5</option>
                                            <option value="6">6</option>
                                            <option value="7">7</option>
                                            <option value="8">8</option>
                                            <option value="9">9</option>
                                            <option value="10">10</option>
                                        </select>
                                    </td>
                                </tr>
                            </tbody>
                        </table>

                        <hr>
                        <div class="content__total">
                            <span id="subtotal">SubTotal: R$0,00</span>
                            <span id="desconto">Desconto: R$0,00</span>
                            <span id="total">Total a Pagar: R$0,00</span>
                        </div>
                    </div>


                    <div class="content__btn">
                        <a href="#" class="btn-primary">Escolher outro horário</a>
                        <a href="#" id="btnContinuar" class="btn-primary">Continuar</a>
                    </div>
                </div>

                <div class="content__col-2">
                    <div class="content__session1">
                        <img class="content__session1--img" src="../../<%= filme.getImg_poster() %>">
                        <div class="content__info">
                            <h3><%= filme.getTitulo()%></h3>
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
        <script src="../../js/pages/room/ticket.js" type="text/javascript"></script>
    </body>
</html>
