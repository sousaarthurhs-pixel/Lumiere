package controle;

import dominio.Sessao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import persistencia.SessaoBD;

@WebServlet("/buscarSessao")
public class BuscarSessaoServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String dataParam = request.getParameter("data");
        String filmeParam = request.getParameter("filme_id");

        LocalDate data = LocalDate.parse(dataParam);
        int filmeId = Integer.parseInt(filmeParam);

        Sessao s = SessaoBD.buscarSessaoPorData(data, filmeId);

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        if (s.getId() != 0) {
            out.print("{\"hora\":\"" + s.getHora() + "\", \"preco\":" + s.getPreco() + ", \"id\":" + s.getId() + "}");
        } else {
            out.print("{}");
        }
    }
}
