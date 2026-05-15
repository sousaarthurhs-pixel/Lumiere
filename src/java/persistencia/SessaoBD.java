package persistencia;

import dominio.Sessao;
import static java.lang.System.out;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.sql.Time;

public class SessaoBD {

    public static int contagem() {
        int count = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere",
                    "root",
                    "admin"
            );

            PreparedStatement st = conecta.prepareStatement("SELECT COUNT(*) FROM sessao");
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

    public static Sessao buscarSessaoPorData(LocalDate data, int filme_id) {

        Sessao s = new Sessao();
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM sessao WHERE data = ? AND filme_id = ?");

            st.setDate(1, Date.valueOf(data));
            st.setInt(2, filme_id);

            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                s.setId(rs.getInt("id"));
                s.setFilme_id(rs.getInt("filme_id"));
                s.setSala_id(rs.getInt("sala_id"));
                s.setData(rs.getDate("data").toLocalDate());
                s.setHora(rs.getTime("hora").toLocalTime());
                s.setPreco(rs.getDouble("preco"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return s;
    }

    public static List<Sessao> buscarSessoesPorDataEFilme(LocalDate data, int filmeId) {

        List<Sessao> lista = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;

            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement(
                    "SELECT * FROM sessao WHERE data = ? AND filme_id = ? ORDER BY hora"
            );

            st.setDate(1, Date.valueOf(data));
            st.setInt(2, filmeId);

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Sessao s = new Sessao();

                s.setId(rs.getInt("id"));
                s.setFilme_id(rs.getInt("filme_id"));
                s.setSala_id(rs.getInt("sala_id"));
                s.setData(rs.getDate("data").toLocalDate());
                s.setHora(rs.getTime("hora").toLocalTime());
                s.setPreco(rs.getDouble("preco"));

                lista.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    public static List<Integer> buscarFilmesComSessao(LocalDate data) {

        List<Integer> filmesIds = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;

            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement(
                    "SELECT DISTINCT filme_id FROM sessao WHERE data = ?"
            );

            st.setDate(1, Date.valueOf(data));

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                filmesIds.add(rs.getInt("filme_id"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return filmesIds;
    }

    public static ArrayList<Sessao> lerSessao() {

        ArrayList<Sessao> sessao = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere",
                    "root",
                    "admin"
            );

            PreparedStatement st = conecta.prepareStatement("SELECT * FROM sessao");
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Sessao s = new Sessao();
                s.setId(rs.getInt("id"));
                s.setFilme_id(rs.getInt("filme_id"));
                s.setSala_id(rs.getInt("sala_id"));
                s.setData(rs.getDate("data").toLocalDate());
                s.setHora(rs.getTime("hora").toLocalTime());
                s.setPreco(rs.getDouble("preco"));

                sessao.add(s);
            }

            rs.close();
            st.close();
            conecta.close();

        } catch (Exception e) {
            System.out.println("Erro: " + e.getMessage());
        }

        return sessao;
    }

    public static ArrayList<Sessao> pesquisarSessao(int id) {
        ArrayList<Sessao> lista = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM sessao WHERE id = ?");

            st.setInt(1, id);

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Sessao s = new Sessao();
                s.setId(rs.getInt("id"));
                s.setFilme_id(rs.getInt("filme_id"));
                s.setSala_id(rs.getInt("sala_id"));
                s.setData(rs.getDate("data").toLocalDate());
                s.setHora(rs.getTime("hora").toLocalTime());
                s.setPreco(rs.getDouble("preco"));

                lista.add(s);
            }
            st.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    public static Sessao buscarSessao(int id) {
        Sessao s = new Sessao();
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM sessao WHERE id = ?");

            st.setInt(1, id);

            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                s.setId(rs.getInt("id"));
                s.setFilme_id(rs.getInt("filme_id"));
                s.setSala_id(rs.getInt("sala_id"));
                s.setData(rs.getDate("data").toLocalDate());
                s.setHora(rs.getTime("hora").toLocalTime());
                s.setPreco(rs.getDouble("preco"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return s;
    }

    public static void excluirSessao(int id) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("DELETE FROM sessao WHERE id = ?");
            st.setInt(1, id);

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static void adicionarSessao(Sessao novaSessao) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("INSERT INTO sessao(filme_id, sala_id, data, hora, preco) VALUES(?,?,?,?,?)");

            st.setInt(1, novaSessao.getFilme_id());
            st.setInt(2, novaSessao.getSala_id());
            st.setDate(3, Date.valueOf(novaSessao.getData()));
            st.setTime(4, Time.valueOf(novaSessao.getHora()));
            st.setDouble(5, novaSessao.getPreco());

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static void atualizarSessao(Sessao s) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");
            st = conecta.prepareStatement(
                    "UPDATE sessao SET filme_id=?, sala_id=?, data=?, hora=?, preco=? WHERE id=?"
            );

            st.setInt(1, s.getFilme_id());
            st.setInt(2, s.getSala_id());
            st.setDate(3, Date.valueOf(s.getData()));
            st.setTime(4, Time.valueOf(s.getHora()));
            st.setDouble(5, s.getPreco());
            st.setInt(6, s.getId());

            st.executeUpdate();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }
}
