package controle;

import dominio.Usuario;
import persistencia.UsuarioBD;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.time.LocalDate;

@WebServlet("/SinginServlet")
public class SinginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String nome = request.getParameter("nome");
        String telefone = request.getParameter("telefone");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");
        int typeUser = Integer.parseInt(request.getParameter("typeUser"));
        LocalDate data = LocalDate.parse(request.getParameter("data_nasc"));

        Usuario userUpdate = new Usuario();
        userUpdate.setNome(nome);
        userUpdate.setTelefone(telefone);
        userUpdate.setEmail(email);
        userUpdate.setSenha(senha);
        userUpdate.setData_nasc(data);
        userUpdate.setTypeUser(typeUser);

        UsuarioBD.adicionarUsuario(userUpdate);

        HttpSession session = request.getSession();
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");

        response.sendRedirect("view/template/account/index.jsp");
    }
}
