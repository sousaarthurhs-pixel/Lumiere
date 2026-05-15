package dominio;

public class Sala {
    private int id;
    private int total_linhas;
    private int total_colunas;
    private String nome;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getTotal_linhas() {
        return total_linhas;
    }

    public void setTotal_linhas(int total_linhas) {
        this.total_linhas = total_linhas;
    }

    public int getTotal_colunas() {
        return total_colunas;
    }

    public void setTotal_colunas(int total_colunas) {
        this.total_colunas = total_colunas;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }
}
