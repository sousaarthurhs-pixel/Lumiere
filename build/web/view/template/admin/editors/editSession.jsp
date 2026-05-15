<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>
<%@page import="dominio.Usuario"%>
<%@page import="persistencia.UsuarioBD"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Sessao s = SessaoBD.buscarSessao(id);
%>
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

                <form action="../../../../UpdateSessionServlet" method="post" class="form">

                    <input type="hidden" name="id" value="<%=s.getId()%>">

                    <input class="form--input"
                           type="text"
                           name="filme_id"
                           placeholder="ID do FIlme"
                           value="<%=s.getFilme_id()%>" required>

                    <input class="form--input"
                           type="text"
                           id="sala_id"
                           name="sala_id"
                           placeholder="ID da Sala"
                           value="<%=s.getSala_id()%>" required>

                    <input class="form--input"
                           type="date"
                           name="data"
                           value="<%=s.getData()%>" required>

                    <input class="form--input"
                           type="time"
                           name="hora"
                           value="<%=s.getHora()%>" required>

                    <input class="form--input"
                           type="text"
                           name="preco"
                           value="<%=s.getPreco()%>" required>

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