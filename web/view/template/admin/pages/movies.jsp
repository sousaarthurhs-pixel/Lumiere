<%@page import="dominio.Filme"%>
<%@page import="persistencia.FilmeBD"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dominio.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null || usuario.getTypeUser() == 0) {
        response.sendRedirect("../../../jsp/login.jsp");
        return;
    }

    String busca = request.getParameter("busca");
    ArrayList<Filme> lista;

    if (busca != null && !busca.trim().isEmpty()) {
        lista = FilmeBD.pesquisarFilme(busca);
    } else {
        lista = FilmeBD.lerFilmes();
    }
%>

<div class="content__header">
    <div class="content__header--wrapper">
        <h1 id="titulo">Filmes</h1>

        <div class="content__buttons">
            <button class="content__buttons--moreOptions btn-primary">
                <span class="material-symbols-outlined">more_vert</span>Mais opções
            </button>
            <a class="btn-primary" href="../admin/adders/addMovie.jsp">
                <span class="material-symbols-outlined">add</span>Adicionar Filme
            </a>
        </div>
    </div>
</div>

<div class="content__main">
    <div class="content__main--wrapper">

        <!-- BUSCA -->
        <div class="session">
            <div class="session__search">
                <input type="text" id="busca" class="session__search--input"
                       placeholder="Buscar por título"
                       value="<%= busca != null ? busca : ""%>">

                <button type="button" onclick="buscarFilmes()" class="session__search--button">
                    <span class="material-symbols-outlined">search</span>
                </button>
            </div>
            <div class="session__filter"> 
                <button type="text" class="session__filter--button">
                    <span class="material-symbols-outlined">filter_alt</span>
                </button> 
            </div>
        </div>

        <!-- TABELA -->
        <div class="sessionTwo">
            <h1>LISTA DE FILMES</h1>

            <div class="sessionTwo__content">
                <table class="sessionTwo__content--table">

                    <thead class="sessionTwo__content--thead">
                        <tr class="sessionTwo__content--tr">
                            <th class="sessionTwo__content--th">ID</th>
                            <th class="sessionTwo__content--th">Título</th>
                            <th class="sessionTwo__content--th">Gênero</th>
                            <th class="sessionTwo__content--th">Classificação</th>
                            <th class="sessionTwo__content--th">Data de início</th>
                            <th class="sessionTwo__content--th">Data de fim</th>
                            <th class="sessionTwo__content--th">Ações</th>
                        </tr>
                    </thead>

                    <tbody class="sessionTwo__content--tbody">
                        <%
                            for (Filme f : lista) {
                        %>
                        <tr class="sessionTwo__content--tr">
                            <td class="sessionTwo__content--td"><%= f.getId()%></td>
                            <td class="sessionTwo__content--td"><%= f.getTitulo()%></td>
                            <td class="sessionTwo__content--td"><%= f.getGenero()%></td>
                            <td class="sessionTwo__content--td"><%= f.getClassificacao()%></td>
                            <td class="sessionTwo__content--td"><%= f.getData_inicio()%></td>
                            <td class="sessionTwo__content--td"><%= f.getData_fim()%></td>

                            <td class="sessionTwo__content--td actions">
                                <a class="btn-edit" href="../admin/editors/editMovie.jsp?id=<%=f.getId()%>">
                                    Editar
                                </a>

                                <a class="btn-delete" 
                                   onclick="return confirm('Deseja realmente excluir este usuário?');"
                                   href="delete/deleteMovie.jsp?id=<%=f.getId()%>">
                                    Excluir
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>

                </table>
            </div>
        </div>

    </div>
</div>