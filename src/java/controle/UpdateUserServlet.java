package controle;

import dominio.Usuario;
import persistencia.UsuarioBD;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.time.LocalDate;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String nome = request.getParameter("nome");
        String telefone = request.getParameter("telefone");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");
        int typeUser = Integer.parseInt(request.getParameter("typeUser"));
        LocalDate data = LocalDate.parse(request.getParameter("data_nasc"));

        if (senha == null || senha.isEmpty()) {
            Usuario usuarioAtual = UsuarioBD.buscarUsuario(id);
            senha = usuarioAtual.getSenha();
        }

        Usuario userUpdate = new Usuario();
        userUpdate.setId(id);
        userUpdate.setNome(nome);
        userUpdate.setTelefone(telefone);
        userUpdate.setEmail(email);
        userUpdate.setSenha(senha);
        userUpdate.setData_nasc(data);
        userUpdate.setTypeUser(typeUser);

        UsuarioBD.atualizarUsuario(userUpdate);

        HttpSession session = request.getSession();
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");

        if (usuarioLogado != null && usuarioLogado.getId() == id) {
            session.setAttribute("usuarioLogado", userUpdate);
        }

        response.sendRedirect("view/template/account/index.jsp");
    }
}
