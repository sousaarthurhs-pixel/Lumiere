package controle;

import dominio.Filme;
import dominio.Sessao;
import dominio.Usuario;
import persistencia.UsuarioBD;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import persistencia.FilmeBD;
import persistencia.SessaoBD;

@WebServlet("/AddSessionServlet")
public class AddSessionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        LocalDate data = LocalDate.parse(request.getParameter("data"));
        LocalTime hora = LocalTime.parse(request.getParameter("hora"));

        Sessao s = new Sessao();

        s.setFilme_id(Integer.parseInt(request.getParameter("filme_id")));
        s.setSala_id(Integer.parseInt(request.getParameter("sala_id")));
        s.setData(data);
        s.setHora(hora);
        s.setPreco(Double.parseDouble(request.getParameter("preco")));

        SessaoBD.adicionarSessao(s);

        response.sendRedirect("view/template/admin/index.jsp");
    }
}
