package controle;

import com.mysql.cj.Session;
import dominio.Filme;
import dominio.Sessao;
import dominio.Usuario;
import persistencia.UsuarioBD;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import static java.lang.System.out;
import java.time.LocalDate;
import java.time.LocalTime;
import persistencia.FilmeBD;
import persistencia.SessaoBD;

@WebServlet("/UpdateSessionServlet")
public class UpdateSessionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        LocalDate data = LocalDate.parse(request.getParameter("data"));
        LocalTime hora = LocalTime.parse(request.getParameter("hora"));

        Sessao s = new Sessao();
        if (request.getParameter("id") == "") {
            try {
                s.setFilme_id(Integer.parseInt(request.getParameter("filme_id")));
                s.setSala_id(Integer.parseInt(request.getParameter("sala_id")));
                s.setData(data);
                s.setHora(hora);
                s.setPreco(Double.parseDouble(request.getParameter("preco")));

                SessaoBD.adicionarSessao(s);

            } catch (Exception e) {
                out.print("Mensagem de erro: " + e.getMessage());
            }

        } else {
            s.setId(Integer.parseInt(request.getParameter("id")));
            s.setFilme_id(Integer.parseInt(request.getParameter("filme_id")));
            s.setSala_id(Integer.parseInt(request.getParameter("sala_id")));
            s.setData(data);
            s.setHora(hora);
            s.setPreco(Double.parseDouble(request.getParameter("preco")));

            SessaoBD.atualizarSessao(s);
        }

        response.sendRedirect("view/template/account/index.jsp");
    }
}
