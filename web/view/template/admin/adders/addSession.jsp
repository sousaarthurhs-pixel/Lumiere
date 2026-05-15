<%@page import="persistencia.FilmeBD"%>
<%@page import="dominio.Filme"%>
<%@page import="dominio.Usuario"%>
<%@page import="persistencia.UsuarioBD"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null) {
        response.sendRedirect("../login/index.jsp");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Editar Usuário</title>
        <link rel="shortcut icon" href="../../image/global/icons/account.svg" type="image/x-icon" />
        <link href="../../../css/global/global.css" rel="stylesheet" type="text/css" />
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
    </head>

    <body>
        <main class="main-login-singin">
            <div class="form-login-singin">
                <a href="../home/index.jsp" class="login--link">
                    <h1>Lumière</h1>
                </a>
                <div class="login-singin__header">
                    <span>Editar Usuário</span>
                </div>

                <form action="../../../../AddSessionServlet" method="post" class="form">

                    <input class="form--input"
                           type="text"
                           name="filme_id"
                           placeholder="ID do FIlme"
                           required>

                    <input class="form--input"
                           type="text"
                           id="sala_id"
                           name="sala_id"
                           placeholder="ID da Sala"
                           required>

                    <input class="form--input"
                           type="date"
                           name="data"
                           required>

                    <input class="form--input"
                           type="time"
                           name="hora"
                          required>

                    <input class="form--input"
                           type="text"
                           name="preco"
                           required>

                    <div class="form--button">
                        <button class="btn-enter" type="submit">
                            Salvar
                        </button>
                    </div>

                </form>
                <div class="login-singin">
                    <a href="../index.jsp" class="login-singin--link">Voltar</a>
                </div>

            </div>

        </main>
        <script src="../../../js/global/phoneMask.js" type="text/javascript"></script>
        <script src="../../../js/global/password.js" type="text/javascript"></script>

    </body>
</html>