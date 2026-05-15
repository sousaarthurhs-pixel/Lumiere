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

                <form action="../../../../AddMovieServlet" method="post" class="form">

                    <input class="form--input"
                           type="text" 
                           name="titulo" 
                           placeholder="Titulo" 
                           required>

                    <input type="number" 
                           name="duracao" 
                           class="form--input" 
                           placeholder="Duração (min)" 
                           required>

                    <input type="text" 
                           name="genero" 
                           class="form--input" 
                           placeholder="Gênero" 
                           required>

                    <textarea name="descricao" 
                              class="form--input" 
                              placeholder="Descrição" 
                              required 
                              rows="5"
                              maxlength="1200"></textarea>

                    <input type="text" 
                           name="trailer"
                           class="form--input" 
                           placeholder="Link do Trailer" 
                           required>

                    <input type="text" 
                           name="img_poster" 
                           class="form--input" 
                           placeholder="URL do Poster" 
                           required>

                    <input type="text" 
                           name="img_banner" 
                           class="form--input" 
                           placeholder="URL do Banner" 
                           required>

                    <input type="number" 
                           name="classificacao" 
                           class="form--input" 
                           placeholder="Classificação (ex: 18)" 
                           required>

                    <input type="number" 
                           step="0.1" 
                           name="avaliacao" 
                           class="form--input" 
                           placeholder="Avaliação (0 a 10)" 
                           required>

                    <input type="date" 
                           name="data_inicio" 
                           class="form--input" 
                           
                           required>

                    <input type="date" 
                           name="data_fim" 
                           class="form--input" 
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