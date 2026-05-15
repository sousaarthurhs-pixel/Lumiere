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
import java.util.List;
import persistencia.SessaoBD;


@WebServlet("/buscarSessoesPorDia")
public class BuscarSessoesPorDiaServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        LocalDate data = LocalDate.parse(request.getParameter("data"));

        List<Integer> filmesIds = SessaoBD.buscarFilmesComSessao(data);

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        StringBuilder json = new StringBuilder("{");

        for (int i = 0; i < filmesIds.size(); i++) {
            int filmeId = filmesIds.get(i);

            List<Sessao> sessoes = SessaoBD.buscarSessoesPorDataEFilme(data, filmeId);

            json.append("\"").append(filmeId).append("\":[");

            for (int j = 0; j < sessoes.size(); j++) {
                Sessao s = sessoes.get(j);

                json.append("{\"hora\":\"").append(s.getHora()).append("\"}");

                if (j < sessoes.size() - 1) json.append(",");
            }

            json.append("]");

            if (i < filmesIds.size() - 1) json.append(",");
        }

        json.append("}");

        out.print(json.toString());
    }
}
