<%@page import="persistencia.SessaoBD"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sessao"%>
<%@page import="persistencia.FilmeBD"%>
<%@page import="persistencia.UsuarioBD"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dominio.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null || usuario.getTypeUser() == 0) {
        response.sendRedirect("../login/index.jsp");
        return;
    }

    
    ArrayList<Sessao> lista;

    lista = SessaoBD.lerSessao();

%>

<div class="content__header">
    <div class="content__header--wrapper">
        <h1>Sessões</h1>
        
        <div class="content__buttons">
            <button class="content__buttons--moreOptions btn-primary">
                <span class="material-symbols-outlined">more_vert</span>Mais opções
            </button>
            
            <a class="btn-primary" href="../admin/adders/addSession.jsp">
                <span class="material-symbols-outlined">add</span>Adicionar Sessão
            </a>
        </div>
        
    </div>
</div>

<div class="content__main">
    <div class="content__main--wrapper">

        <div class="session">
            <div class="session__search">
                <input type="text" id="busca" class="session__search--input"
                       placeholder="Buscar por nome"
                       value="">

                <button type="button" onclick="buscarUsuarios()" class="session__search--button">
                    <span class="material-symbols-outlined">search</span>
                </button>
            </div>
                       
            <div class="session__filter"> 
                <button type="text" class="session__filter--button">
                    <span class="material-symbols-outlined">filter_alt</span>
                </button> 
            </div>
        </div>
                       

        <div class="sessionTwo">
            <h1>LISTA DE SESSÕES</h1>

            <div class="sessionTwo__content">
                <table class="sessionTwo__content--table">
                    <thead class="sessionTwo__content--thead">
                        <tr class="sessionTwo__content--tr">
                            <th class="sessionTwo__content--th">ID</th>
                            <th class="sessionTwo__content--th">Filme ID</th>
                            <th class="sessionTwo__content--th">Sala ID</th>
                            <th class="sessionTwo__content--th">Data</th>
                            <th class="sessionTwo__content--th">Hora</th>
                            <th class="sessionTwo__content--th">Preço</th>
                            <th class="sessionTwo__content--th">Ações</th>
                        </tr>
                    </thead>

                    <tbody class="sessionTwo__content--tbody">
                        <%
                            for (Sessao s : lista) {
                        %>
                        <tr class="sessionTwo__content--tr">
                            <td class="sessionTwo__content--td"><%= s.getId()%></td>
                            <td class="sessionTwo__content--td"><%= s.getFilme_id() %></td>
                            <td class="sessionTwo__content--td"><%= s.getSala_id()%></td>
                            <td class="sessionTwo__content--td"><%= s.getData()%></td>
                            <td class="sessionTwo__content--td"><%= s.getHora()%></td>
                            <td class="sessionTwo__content--td"><%= s.getPreco()%></td>

                            <td class="sessionTwo__content--td actions">
                                <a class="btn-edit" href="editors/editSession.jsp?id=<%=s.getId()%>">
                                    Editar
                                </a>

                                <a class="btn-delete"
                                   href='delete/deleteSession.jsp?id=<%=s.getId()%>'
                                   onclick="return confirm('Deseja realmente excluir esta Sessão?');">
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
