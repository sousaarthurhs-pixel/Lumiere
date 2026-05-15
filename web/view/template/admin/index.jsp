<%@page import="dominio.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null) {
        response.sendRedirect("../login/index.jsp");
        return;
    } else if(usuario.getTypeUser() == 0){
        response.sendRedirect("../home/index.jsp");
    }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">


    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../css/pages/admin/index.css" rel="stylesheet" type="text/css"/>
        <link rel="shortcut icon" href="../../image/global/icons/favicon.ico" type="image/x-icon">
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
        <link rel="stylesheet"
              href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0&icon_names=add,search,filter_alt,more_vert,movie,person,chair,menu,account_circle" />
        <title>Lumière</title>
    </head>

    <body>
        <nav class="navbar">
            <button class="navbar--menu">
                <span class="material-symbols-outlined">menu</span>
            </button>

            <a href="#" data-page="pages/inicio.jsp">
                <h1>Lumière</h1>
            </a>

            <a href="adminAccount.jsp" class="navbar--link">
                <span class="material-symbols-outlined">account_circle</span>
                <span class="navbar--span"><%=usuario.getNome()%></span>
            </a>
        </nav>
            
        <div class="overlay"></div>
        
        <main class="main">
            <div class="main__tabBar">
                <a href="#" class="main__tabBar--options active" data-page="pages/home.jsp">Início</a>
                <a href="#" class="main__tabBar--options" data-page="pages/users.jsp">Usuários</a>
                <a href="#" class="main__tabBar--options" data-page="pages/movies.jsp">Filmes</a>
                <a href="#" class="main__tabBar--options" data-page="pages/sessions.jsp">Sessões</a>
                <a href="../account/logout.jsp" class="main__tabBar--last-option">Sair</a>
            </div>
            
            <div id="content-area" class="main__content">
            </div>
        </main>
        <script src="../../js/pages/admin/options.js" type="text/javascript"></script>
    </body>
</html>