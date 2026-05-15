<!DOCTYPE html>

<%
    String msg = request.getParameter("msg");
%>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="shortcut icon" href="../../image/global/icons/account.svg" type="image/x-icon" />
        <link href="../../css/pages/login-singin/index.css" rel="stylesheet" type="text/css" />
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
        <title>Lumière</title>
    </head>

    <body>
        <main class="main-login-singin">
            <div class="form-login-singin">
                <a href="../home/index.jsp" class="login--link">
                    <h1>Lumière</h1>
                </a>

                <header class="login-singin__header">
                    <h4>Log in</h4>
                    <%if (msg != null) {%>
                    <h4 class="error">Usuário não encontrado!</h4>
                    <%}%>
                </header>

                <form class="form" action="../../../LoginServlet" method="post">
                    <input type="email" name="email" id="email" class="form--input" placeholder="Email" required>

                    <div class="password-wrapper">
                        <input type="password" name="senha" id="password" class="form--input" placeholder="Senha" required>
                        <span class="material-symbols-outlined toggle-password" data-target="password" role="button" aria-label="Mostrar senha" tabindex="0">visibility</span>
                    </div>

                    <div class="form--button">
                        <button class="btn-enter" type="submit">Entrar</button>
                    </div>
                </form>
                
                <div class="login-singin">
                    <span class="login-singin--span">Ainda não possui cadastro? 
                        <a href="../singin/index.jsp" class="login-singin--link">Clique aqui</a>
                    </span>
                </div>
            </div>
        </main>
        <script src="../../js/global/password.js" type="text/javascript"></script>
    </body>

</html>
