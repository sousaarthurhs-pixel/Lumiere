package persistencia;

import dominio.Assento;
import static java.lang.System.out;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class AssentoBD {

    public static void criarAssento(Assento novoAssento) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("INSERT INTO assento(sala_id, sessao_id, user_id, fileira, coluna) VALUES(?,?,?,?,?)");

            st.setInt(1, novoAssento.getSala_id());
            st.setInt(2, novoAssento.getSessao_id());
            st.setInt(3, novoAssento.getUser_id());
            st.setInt(4, novoAssento.getFileira());
            st.setInt(5, novoAssento.getColuna());

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static ArrayList<Assento> buscarAssentos(int sessao_id, int user_id, int sala_id) {
        ArrayList<Assento> lista = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM assento WHERE sessao_id = ? and user_id = ? and sala_id = ?");

            st.setInt(1, sessao_id);
            st.setInt(2, user_id);
            st.setInt(3, sala_id);

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Assento s = new Assento();
                s.setId(rs.getInt("id"));
                s.setSessao_id(rs.getInt("sessao_id"));
                s.setUser_id(rs.getInt("user_id"));
                s.setSala_id(rs.getInt("sala_id"));
                s.setFileira(rs.getInt("fileira"));
                s.setColuna(rs.getInt("coluna"));

                lista.add(s);
            }
            st.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }
}
