<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="persistencia.ReservaBD"%>
<%@page import="dominio.Reserva"%>
<%@page import="dominio.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.time.format.DateTimeFormatter" %>
<%@page import="java.text.SimpleDateFormat" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null) {
        response.sendRedirect("../login/index.jsp");
        return;
    } else if (usuario.getTypeUser() == 1) {
        response.sendRedirect("../admin/index.jsp");
    }

    ArrayList<Reserva> reserva = ReservaBD.buscarReservaPorUsuario(usuario.getId());
    ArrayList<Sessao> sessao = new ArrayList<>();

    for (Reserva r : reserva) {
        sessao.add(SessaoBD.buscarSessao(r.getSessao_id()));
    }

    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    String dataFormatada = usuario.getData_nasc().format(formatter);


%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="shortcut icon" href="../../image/global/icons/account.svg" type="image/x-icon" />
        <link href="../../css/pages/account/index.css" rel="stylesheet" type="text/css"/>
        <title>Meu Perfil</title>
    </head>
    <body>
        <main>
            <div class="header">
                <div class="header__left">
                    <a href="../home/index.jsp" class="header__left--link">
                        <img src="../../image/global/icons/left.svg" class="header__left--arrow" alt="Voltar"/>
                    </a>
                </div>

                <div class="header__profile">
                    <img src="../../image/global/icons/account.svg" alt="Imagem usuário" class="header__profile--image"/>
                </div>
            </div>

            <div class="information">
                <h1>Informações Pessoais</h1>
                <hr>

                <table class="information__table">
                    <tr>
                        <td class="information__data">
                            <span class="information__data--title">Nome</span>
                            <p class="information__data--value"><%= usuario.getNome()%></p>
                        </td>

                        <td class="information__data">
                            <span class="information__data--title">Data de nascimento</span>
                            <p class="information__data--value"><%= dataFormatada%></p>
                        </td>
                    </tr>

                    <tr>
                        <td class="information__data">
                            <span class="information__data--title">Telefone</span>
                            <p class="information__data--value"><%= usuario.getTelefone()%></p>
                        </td>

                        <td class="information__data">
                            <span class="information__data--title">Email</span>
                            <p class="information__data--value"><%= usuario.getEmail()%></p>
                        </td>
                    </tr>
                </table>
                <a class="information--button btn-edit" href="edit.jsp?id=<%=usuario.getId()%>">Editar</a>
            </div>

            <div class="sessions">
                <h1>Sessões Abertas</h1>
                <hr>

                <div class="sessions__list">

                    <% for (Sessao f : sessao) {%>
                    <div class="sessions__card">
                        <a href="../ticket/index.jsp?sessaoId=<%=f.getId()%>&userId=<%= usuario.getId()%>&salaId=<%= f.getSala_id()%>" class="sessions__card--title"><%
                            Filme filme = new Filme();
                            filme = FilmeBD.buscarFilme(f.getFilme_id());
                            %><%= filme.getTitulo()%></a>
                        <span class="sessions__card--hour">Horario:<%= f.getHora()%></span>
                        <span class="sessions__card--room">Sala: Sala 2</span>
                    </div>
                    <%}%>
                </div>
            </div>

            <div class="sessions">
                <h1>Sessões Fechadas</h1>
                <hr>
                <div class="sessions__list">
                    <span class="sessions__card--room">EM CONSTRUÇÃO</span>
                </div>
                <!--                <div class="sessions__list">
                                    <div class="sessions__card">
                                        <a href="#" class="sessions__card--title">Sherk 3</a>
                                        <span class="sessions__card--hour">Horario: 19h</span>
                                        <span class="sessions__card--room">Sala: Sala 1</span>
                                    </div>
                
                                    <div class="sessions__card">
                                        <a href="#" class="sessions__card--title">Sherk 3</a>
                                        <span class="sessions__card--hour">Horario: 19h</span>
                                        <span class="sessions__card--room">Sala: Sala 1</span>
                                    </div>
                
                                    <div class="sessions__card">
                                        <a href="#" class="sessions__card--title">Sherk 3</a>
                                        <span class="sessions__card--hour">Horario: 19h</span>
                                        <span class="sessions__card--room">Sala: Sala 1</span>
                                    </div>
                                </div>-->
            </div>

            <div class="logout">
                <a href="logout.jsp" class="btn-delete" onclick="return confirm('Deseja finalizar a sessão?');">Finalizar sessão</a>
            </div>  
        </main>
    </body>
</html>
