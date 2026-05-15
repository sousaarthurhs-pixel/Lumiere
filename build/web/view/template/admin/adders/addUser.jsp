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

                <form action="../../../../SinginServlet" method="post" class="form" autocomplete="off">

                    <input class="form--input"
                           type="text"
                           name="nome"
                           placeholder="Nome"
                           required>

                    <input class="form--input"
                           type="text"
                           id="phone"
                           name="telefone"
                           placeholder="Telefone"
                           required>

                    <input class="form--input"

                           name="email"
                           value=""
                           autocomplete="off"
                           placeholder="Email"
                           type="text"
                           readonly
                           onfocus="this.removeAttribute('readonly'); this.type = 'email';"
                           required>

                    <input class="form--input"
                           type="date"
                           name="data_nasc"
                           required>

                    <div class="password-wrapper">
                        <input 
                            name="senha" 
                            id="password" 
                            class="form--input" 
                            placeholder="Senha"
                            autocomplete="off"
                            type="text"
                            readonly
                            onfocus="this.removeAttribute('readonly'); this.type = 'password';"
                            required>

                        <span class="material-symbols-outlined toggle-password" data-target="password" role="button" aria-label="Mostrar senha" tabindex="0">visibility</span>
                    </div>

                    <div class="form__type">
                        <span>Tipo de usuário: </span>
                        <div class="form__radio">
                            <input type="radio" id="user" name="typeUser" value="0"
                                   class="form__type--radio">
                            <label for="user">Cliente</label>

                            <input type="radio" id="admin" name="typeUser" value="1"
                                   class="form__type--radio">
                            <label for="admin">Administrador</label>
                        </div>
                    </div>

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