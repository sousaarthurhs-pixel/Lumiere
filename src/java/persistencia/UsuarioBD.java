package persistencia;

import dominio.Usuario;
import static java.lang.System.out;
import java.util.ArrayList;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.ResultSet;

public class UsuarioBD {

    public static int contagem() {
        int count = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere",
                    "root",
                    "admin"
            );

            PreparedStatement st = conecta.prepareStatement("SELECT COUNT(*) FROM user");
            ResultSet rs = st.executeQuery();
            rs.next();
            count = rs.getInt(1);

            rs.close();
            st.close();
            conecta.close();

        } catch (Exception e) {
            System.out.println("Erro: " + e.getMessage());
        }

        return count;
    }

    public static void adicionarUsuario(Usuario novoUser) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("INSERT INTO user(nome, data_nasc, telefone, email, senha, type_user) VALUES(?,?,?,?,?,?)");
            st.setString(1, novoUser.getNome());
            st.setDate(2, Date.valueOf(novoUser.getData_nasc()));
            st.setString(3, novoUser.getTelefone().replaceAll("[^0-9]", ""));
            st.setString(4, novoUser.getEmail());
            st.setString(5, novoUser.getSenha());
            st.setInt(6, novoUser.getTypeUser());

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static ArrayList<Usuario> lerUsuarios() {

        ArrayList<Usuario> users = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conecta = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bancolumiere",
                    "root",
                    "admin"
            );

            PreparedStatement st = conecta.prepareStatement("SELECT * FROM user");
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setNome(rs.getString("nome"));
                u.setData_nasc(rs.getDate("data_nasc").toLocalDate());
                u.setTelefone(rs.getString("telefone"));
                u.setEmail(rs.getString("email"));
                u.setSenha(rs.getString("senha"));
                u.setTypeUser(rs.getInt("type_user"));

                users.add(u);
            }

            rs.close();
            st.close();
            conecta.close();

        } catch (Exception e) {
            System.out.println("Erro: " + e.getMessage());
        }

        return users;
    }

    public static void excluirUsuario(int idUser) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("DELETE FROM user WHERE id = ?");
            st.setInt(1, idUser);

            st.executeUpdate();
            st.close();
            conecta.close();
        } catch (ClassNotFoundException | SQLException x) {
            out.print("Mensagem de erro: " + x.getMessage());
        }
    }

    public static Usuario buscarUsuario(int id) {
        Usuario u = new Usuario();
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM user WHERE id = ?");

            st.setInt(1, id);

            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                u.setId(rs.getInt("id"));
                u.setNome(rs.getString("nome"));
                u.setTelefone(rs.getString("telefone"));
                u.setEmail(rs.getString("email"));
                u.setSenha(rs.getString("senha"));
                u.setData_nasc(rs.getDate("data_nasc").toLocalDate());
                u.setTypeUser(rs.getInt("type_user"));

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return u;
    }

    public static void atualizarUsuario(Usuario u) {
        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");
            st = conecta.prepareStatement(
                    "UPDATE user SET nome=?, telefone=?, email=?, data_nasc=?, senha=?, type_user=? WHERE id=?"
            );

            st.setString(1, u.getNome());
            st.setString(2, u.getTelefone());
            st.setString(3, u.getEmail());
            st.setDate(4, Date.valueOf(u.getData_nasc()));
            st.setString(5, u.getSenha());
            st.setInt(6, u.getTypeUser());
            st.setInt(7, u.getId());

            st.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Usuario validarLogin(String email, String senha) {

        Usuario u = null;

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");
            st = conecta.prepareStatement(
                    "SELECT * FROM user WHERE email=? AND senha=?"
            );

            st.setString(1, email);
            st.setString(2, senha);
            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                u = new Usuario();

                u.setId(rs.getInt("id"));
                u.setNome(rs.getString("nome"));
                u.setEmail(rs.getString("email"));
                u.setSenha(rs.getString("senha"));
                u.setData_nasc(rs.getDate("data_nasc").toLocalDate());
                u.setTelefone(rs.getString("telefone"));
                u.setTypeUser(rs.getInt("type_user"));

            }

        } catch (Exception e) {
            System.out.println("Erro login: " + e);
        }

        return u;
    }

    public static ArrayList<Usuario> pesquisarUsuario(String nome) {
        ArrayList<Usuario> lista = new ArrayList<>();

        try {
            Connection conecta;
            PreparedStatement st;
            Class.forName("com.mysql.cj.jdbc.Driver");

            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/bancolumiere", "root", "admin");

            st = conecta.prepareStatement("SELECT * FROM user WHERE nome LIKE ?");

            st.setString(1, "%" + nome + "%");

            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setNome(rs.getString("nome"));
                u.setTelefone(rs.getString("telefone"));
                u.setEmail(rs.getString("email"));
                u.setData_nasc(rs.getDate("data_nasc").toLocalDate());
                u.setTypeUser(rs.getInt("type_user"));

                lista.add(u);
            }
            st.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }
}
