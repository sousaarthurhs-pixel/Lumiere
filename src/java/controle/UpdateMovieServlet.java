package controle;

import dominio.Filme;
import dominio.Usuario;
import persistencia.UsuarioBD;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import static java.lang.System.out;
import java.time.LocalDate;
import persistencia.FilmeBD;

@WebServlet("/UpdateMovieServlet")
public class UpdateMovieServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        LocalDate dataInicio = LocalDate.parse(request.getParameter("data_inicio"));
        LocalDate dataFim = LocalDate.parse(request.getParameter("data_fim"));

        Filme u = new Filme();
        if (request.getParameter("id") == "") {
            try {
                u.setTitulo(request.getParameter("titulo"));
                u.setDuracao(Integer.parseInt(request.getParameter("duracao")));
                u.setGenero(request.getParameter("genero"));
                u.setDescricao(request.getParameter("descricao"));
                u.setTrailer(request.getParameter("trailer"));
                u.setImg_poster(request.getParameter("img_poster"));
                u.setImg_banner(request.getParameter("img_banner"));
                u.setClassificacao(Integer.parseInt(request.getParameter("classificacao")));
                u.setAvaliacao(Double.parseDouble(request.getParameter("avaliacao")));
                u.setData_inicio(dataInicio);
                u.setData_fim(dataFim);

                FilmeBD.adicionarFilme(u);

            } catch (Exception e) {
                out.print("Mensagem de erro: " + e.getMessage());
            }

        } else {
            u.setId(Integer.parseInt(request.getParameter("id")));
            u.setTitulo(request.getParameter("titulo"));
            u.setDuracao(Integer.parseInt(request.getParameter("duracao")));

            u.setGenero(request.getParameter("genero"));
            u.setDescricao(request.getParameter("descricao"));
            u.setTrailer(request.getParameter("trailer"));
            u.setImg_poster(request.getParameter("img_poster"));
            u.setImg_banner(request.getParameter("img_banner"));
            u.setClassificacao(Integer.parseInt(request.getParameter("classificacao")));
            u.setAvaliacao(Double.parseDouble(request.getParameter("avaliacao")));
            u.setData_inicio(dataInicio);
            u.setData_fim(dataFim);

            FilmeBD.atualizarFilme(u);
        }

        response.sendRedirect("view/template/account/index.jsp");
    }
}
