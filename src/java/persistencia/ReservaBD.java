package persistencia;

import dominio.Reserva;
import static java.lang.System.out;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class ReservaBD {

    public static void criarReserva(Reserva novaReserva) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("INSERT INTO reserva(user_id, sala_id, sessao_id) VALUES(?,?,?)");

            st.setInt(1, novaReserva.getUser_id());
            st.setInt(2, novaReserva.getSala_id());
            st.setInt(3, novaReserva.getSessao_id());

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static ArrayList<Reserva> buscarReservaPorUsuario(int user_id) {
        ArrayList<Reserva> lista = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM reserva WHERE user_id = ?");

            st.setInt(1, user_id);

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Reserva r = new Reserva();
                r.setId(rs.getInt("id"));
                r.setSala_id(rs.getInt("sala_id"));
                r.setSessao_id(rs.getInt("sessao_id"));
                r.setUser_id(rs.getInt("user_id"));

                lista.add(r);
            }
            st.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    public static Reserva buscarReservaEspecifica(int sessao_id, int user_id, int sala_id) {
        Reserva reserva = new Reserva();
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM reserva WHERE sessao_id = ?, user_id = ?, sala_id = ?");

            st.setInt(1, sessao_id);
            st.setInt(2, user_id);
            st.setInt(3, sala_id);

            ResultSet rs = st.executeQuery();

            reserva.setId(rs.getInt("id"));
            reserva.setSala_id(rs.getInt("sala_id"));
            reserva.setSessao_id(rs.getInt("sessao_id"));
            reserva.setUser_id(rs.getInt("user_id"));

            st.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return reserva;
    }
}
