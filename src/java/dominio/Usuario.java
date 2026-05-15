package dominio;

import java.time.LocalDate;

public class Usuario {

    private int id;

    private String nome;
    private LocalDate data_nasc;
    private String telefone;
    private String email;
    private String senha;
    private int typeUser;

    public void setId(int id) {
        this.id = id;
    }

    public int getId() {
        return id;
    }

    public String getNome() {
        return nome;
    }

    public void setTypeUser(int typeUser) {
        this.typeUser = typeUser;
    }

    public int getTypeUser() {
        return typeUser;
    }

    public LocalDate getData_nasc() {
        return data_nasc;
    }

    public String getTelefone() {
        return telefone;
    }

    public String getEmail() {
        return email;
    }

    public String getSenha() {
        return senha;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public void setData_nasc(LocalDate data_nasc) {
        this.data_nasc = data_nasc;
    }

    public void setTelefone(String telefone) {
        this.telefone = telefone;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setSenha(String senha) {
        this.senha = senha;
    }

    public String toString() {
        return "Usuario{"
                + "ID   ='" + id + '\''
                + "nome='" + nome + '\''
                + ", data_nasc='" + data_nasc + '\''
                + ", telefone='" + telefone + '\''
                + ", email='" + email + '\''
                + ", typeUser=" + typeUser
                + '}';
    }
}
