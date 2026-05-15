<!DOCTYPE html>
<html lang="pt-BR">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="shortcut icon" href="../../image/global/icons/account.svg" type="image/x-icon" />
        <link href="../../css/pages/login-singin/index.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
        <title>Lumière</title>
    </head>

    <body>
        <main class="main-login-singin">
            <div class="form-login-singin">
                <a href="../home/index.jsp" class="login--link">
                    <h1>Lumière</h1>
                </a>

                <div class="login-singin__header">
                    <span>Sing in</span>
                </div>
                
                <form method="post" action="../../../SinginServlet" class="form">

                    <input type="text" name="nome" id="Name" class="form--input" placeholder="Nome Completo" required>
                    <input type="text" name="data_nasc" placeholder="Data" onfocus="this.type = 'date'" onblur="if (!this.value)
                            this.type = 'text'" class="form--input" required>
                    <input type="tel" name="telefone" id="phone" class="form--input" placeholder="Telefone" required>
                    <input type="email" name="email" id="email" class="form--input" placeholder="Email" required>

                    <div class="password-wrapper">
                        <input type="password" name="senha" id="password" class="form--input" placeholder="Senha" required>
                        <span class="material-symbols-outlined toggle-password" data-target="password" role="button"
                              aria-label="Mostrar senha" tabindex="0">
                            visibility
                        </span>
                    </div>

                    <div class="password-wrapper">
                        <input type="password" name="repet-password" id="repet-password" class="form--input"
                               placeholder="Repetir a senha" required>
                        <span class="material-symbols-outlined toggle-password" data-target="repet-password" role="button"
                              aria-label="Mostrar senha" tabindex="0">
                            visibility
                        </span>
                    </div>
                    
                    
                    <input type="hidden" name="typeUser" value="0">
                    <div class="form--button">
                        <button class="btn-enter" type="submit">Cadastrar</button>
                    </div>
                </form>



                <div class="login-singin">
                    <span class="login-singin--span">Já possui cadastro? <a href="../login/index.jsp" class="login-singin--link">Clique aqui</a></span>
                </div>
            </div>
        </main>

        <script src="../../js/global/password.js" type="text/javascript"></script>
        <script src="../../js/global/phoneMask.js" type="text/javascript"></script>
    </body>

</html>
