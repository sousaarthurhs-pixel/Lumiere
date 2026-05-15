package persistencia;

import dominio.Filme;
import static java.lang.System.out;
import java.util.ArrayList;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.ResultSet;

public class FilmeBD {

    public static int contagem() {
        int count = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere",
                    "root",
                    "admin"
            );

            PreparedStatement st = conecta.prepareStatement("SELECT COUNT(*) FROM filme");
            ResultSet rs = st.executeQuery();
            rs.next();      // vai para a primeira linha
            count = rs.getInt(1);

            rs.close();
            st.close();
            conecta.close();

        } catch (Exception e) {
            System.out.println("Erro: " + e.getMessage());
        }

        return count;
    }

    public static void adicionarFilme(Filme novoFilme) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("INSERT INTO filme(titulo, duracao, genero, descricao, trailer, img_poster, img_banner, classificação, avaliacao, data_inicio, data_fim) VALUES(?,?,?,?,?,?,?,?,?,?,?)");
            st.setString(1, novoFilme.getTitulo());
            st.setInt(2, novoFilme.getDuracao());
            st.setString(3, novoFilme.getGenero());
            st.setString(4, novoFilme.getDescricao());
            st.setString(5, novoFilme.getTrailer());
            st.setString(6, novoFilme.getImg_poster());
            st.setString(7, novoFilme.getImg_banner());
            st.setInt(8, novoFilme.getClassificacao());
            st.setDouble(9, novoFilme.getAvaliacao());
            st.setDate(10, Date.valueOf(novoFilme.getData_inicio()));
            st.setDate(11, Date.valueOf(novoFilme.getData_fim()));

            st.executeUpdate();
            st.close();
             conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static ArrayList<Filme> lerFilmes() {

        ArrayList<Filme> filme = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere",
                    "root",
                    "admin"
            );

            PreparedStatement st = conecta.prepareStatement("SELECT * FROM filme");
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Filme f = new Filme();
                f.setId(rs.getInt("id"));
                f.setTitulo(rs.getString("titulo"));
                f.setDuracao(rs.getInt("duracao"));
                f.setGenero(rs.getString("genero"));
                f.setDescricao(rs.getString("descricao"));
                f.setTrailer(rs.getString("trailer"));
                f.setImg_poster(rs.getString("img_poster"));
                f.setImg_banner(rs.getString("img_banner"));
                f.setClassificacao(rs.getInt("classificação"));
                f.setAvaliacao(rs.getDouble("avaliacao"));
                f.setData_inicio(rs.getDate("data_inicio").toLocalDate());
                f.setData_fim(rs.getDate("data_fim").toLocalDate());

                filme.add(f);
            }

            rs.close();
            st.close();
            conecta.close();

        } catch (Exception e) {
            System.out.println("Erro: " + e.getMessage());
        }

        return filme;
    }

    public static Filme buscarFilme(int id) {
        Filme f = new Filme();
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM filme WHERE id = ?");

            st.setInt(1, id);

            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                f.setId(rs.getInt("id"));
                f.setTitulo(rs.getString("titulo"));
                f.setDuracao(rs.getInt("duracao"));
                f.setGenero(rs.getString("genero"));
                f.setDescricao(rs.getString("descricao"));
                f.setTrailer(rs.getString("trailer"));
                f.setImg_poster(rs.getString("img_poster"));
                f.setImg_banner(rs.getString("img_banner"));
                f.setClassificacao(rs.getInt("classificação"));
                f.setAvaliacao(rs.getDouble("avaliacao"));
                f.setData_inicio(rs.getDate("data_inicio").toLocalDate());
                f.setData_fim(rs.getDate("data_fim").toLocalDate());
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

    public static void atualizarFilme(Filme u) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");
            st = conecta.prepareStatement(
                    "UPDATE filme SET titulo=?, duracao=?, genero=?, descricao=?, trailer=?, img_poster=?, img_banner=?, classificação=?, avaliacao=?, data_inicio=?, data_fim=?  WHERE id=?"
            );

            st.setString(1, u.getTitulo());
            st.setInt(2, u.getDuracao());
            st.setString(3, u.getGenero());
            st.setString(4, u.getDescricao());
            st.setString(5, u.getTrailer());
            st.setString(6, u.getImg_poster());
            st.setString(7, u.getImg_banner());
            st.setInt(8, u.getClassificacao());
            st.setDouble(9, u.getAvaliacao());
            st.setDate(10, Date.valueOf(u.getData_inicio()));
            st.setDate(11, Date.valueOf(u.getData_fim()));
            st.setInt(12, u.getId());

            st.executeUpdate();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

    public static void excluirFilme(int id) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("DELETE FROM filme WHERE id = ?");
            st.setInt(1, id);

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static ArrayList<Filme> pesquisarFilme(String titulo) {
        ArrayList<Filme> lista = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");
            st = conecta.prepareStatement("SELECT * FROM filme WHERE titulo LIKE ?");

            st.setString(1, "%" + titulo + "%");

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Filme f = new Filme();

                f.setId(rs.getInt("id"));
                f.setTitulo(rs.getString("titulo"));
                f.setDuracao(rs.getInt("duracao"));
                f.setGenero(rs.getString("genero"));
                f.setDescricao(rs.getString("descricao"));
                f.setTrailer(rs.getString("trailer"));
                f.setImg_poster(rs.getString("img_poster"));
                f.setImg_banner(rs.getString("img_banner"));
                f.setClassificacao(rs.getInt("classificação"));
                f.setAvaliacao(rs.getDouble("avaliacao"));
                f.setData_inicio(rs.getDate("data_inicio").toLocalDate());
                f.setData_fim(rs.getDate("data_fim").toLocalDate());

                lista.add(f);
            }

            st.close();
        } catch (Exception e) {
            System.out.println("Erro ao buscar filmes: " + e);
        }

        return lista;
    }
}
