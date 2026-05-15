package controle;

import dominio.Usuario;
import persistencia.UsuarioBD;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        UsuarioBD usuarioBD = new UsuarioBD();

        Usuario usuario = usuarioBD.validarLogin(email, senha);

        if (usuario.getTypeUser() == 0) {

            HttpSession sessao = request.getSession();
            sessao.setAttribute("usuarioLogado", usuario);

            response.sendRedirect("view/template/home/index.jsp");

        } else if (usuario.getTypeUser() == 1) {

            HttpSession sessao = request.getSession();
            sessao.setAttribute("usuarioLogado", usuario);

            response.sendRedirect("view/template/admin/index.jsp");

        } else {
            response.sendRedirect("view/template/login/index.jsp?erro=1");
        }
    }
}
