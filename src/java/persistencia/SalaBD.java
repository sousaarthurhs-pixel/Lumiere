package persistencia;

import dominio.Sala;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class SalaBD {

    public static Sala buscarSala(int id) {
        Sala sala = new Sala();
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM sala WHERE id = ?");

            st.setInt(1, id);

            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                sala.setId(rs.getInt("id"));
                sala.setTotal_linhas(rs.getInt("total_linhas"));
                sala.setTotal_colunas(rs.getInt("total_colunas"));
                sala.setNome(rs.getString("nome"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return sala;
    }

    public static List<String> buscarAssentosOcupados(int sessaoId) {
        List<String> ocupados = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT fileira, coluna FROM assento WHERE sessao_id = ?");

            st.setInt(1, sessaoId);

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                int fileira = rs.getInt("fileira");
                int coluna = rs.getInt("coluna");

                ocupados.add(fileira + "-" + coluna);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ocupados;
    }
}
