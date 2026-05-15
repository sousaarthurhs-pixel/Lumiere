<%@page import="persistencia.UsuarioBD"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dominio.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null || usuario.getTypeUser() == 0) {
        response.sendRedirect("login.jsp");
        return;
    }

    String busca = request.getParameter("busca");
    ArrayList<Usuario> lista;

    if (busca != null && !busca.trim().isEmpty()) {
        lista = UsuarioBD.pesquisarUsuario(busca);
    } else {
        lista = UsuarioBD.lerUsuarios();
    }
%>

<div class="content__header">
    <div class="content__header--wrapper">
        <h1>Usuários</h1>
        
        <div class="content__buttons">
            <button class="content__buttons--moreOptions btn-primary">
                <span class="material-symbols-outlined">more_vert</span>Mais opções
            </button>
            
            <a class="btn-primary" href="../admin/adders/addUser.jsp">
                <span class="material-symbols-outlined">add</span>Adicionar Usuário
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
                       value="<%= busca != null ? busca : ""%>">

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
            <h1>LISTA DE USUÁRIOS</h1>

            <div class="sessionTwo__content">
                <table class="sessionTwo__content--table">
                    <thead class="sessionTwo__content--thead">
                        <tr class="sessionTwo__content--tr">
                            <th class="sessionTwo__content--th">ID</th>
                            <th class="sessionTwo__content--th">Nome</th>
                            <th class="sessionTwo__content--th">Nascimento</th>
                            <th class="sessionTwo__content--th">Telefone</th>
                            <th class="sessionTwo__content--th">Email</th>
                            <th class="sessionTwo__content--th">Tipo</th>
                            <th class="sessionTwo__content--th">Ações</th>
                        </tr>
                    </thead>

                    <tbody class="sessionTwo__content--tbody">
                        <%
                            for (Usuario u : lista) {
                        %>
                        <tr class="sessionTwo__content--tr">
                            <td class="sessionTwo__content--td"><%= u.getId()%></td>
                            <td class="sessionTwo__content--td"><%= u.getNome()%></td>
                            <td class="sessionTwo__content--td"><%= u.getData_nasc()%></td>
                            <td class="sessionTwo__content--td"><%= u.getTelefone()%></td>
                            <td class="sessionTwo__content--td"><%= u.getEmail()%></td>
                            <td class="sessionTwo__content--td"><%= u.getTypeUser()%></td>

                            <td class="sessionTwo__content--td actions">
                                <a class="btn-edit" href="editors/editUser.jsp?id=<%=u.getId()%>">
                                    Editar
                                </a>

                                <a class="btn-delete"
                                   href='delete/deleteUser.jsp?id=<%=u.getId()%>'
                                   onclick="return confirm('Deseja realmente excluir este usuário?');">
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