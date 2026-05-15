package dominio;

import java.time.LocalDate;
import java.util.Date;

public class Filme {
    private int id;
    private String titulo;
    private int duracao;
    private String genero;
    private String descricao;
    private String trailer;
    private String img_poster;
    private String img_banner;
    private int classificacao;
    private double avaliacao;
    private LocalDate data_inicio;
    private LocalDate data_fim;  

    public int getId() {
        return id;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getGenero() {
        return genero;
    }

    public String getDescricao() {
        return descricao;
    }

    public String getTrailer() {
        return trailer;
    }

    public String getImg_poster() {
        return img_poster;
    }

    public String getImg_banner() {
        return img_banner;
    }

    public int getClassificacao() {
        return classificacao;
    }

    public double getAvaliacao() {
        return avaliacao;
    }

    public LocalDate getData_inicio() {
        return data_inicio;
    }

    public LocalDate getData_fim() {
        return data_fim;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public void setGenero(String genero) {
        this.genero = genero;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public void setTrailer(String trailer) {
        this.trailer = trailer;
    }

    public void setImg_poster(String img_poster) {
        this.img_poster = img_poster;
    }

    public void setImg_banner(String img_banner) {
        this.img_banner = img_banner;
    }

    public void setClassificacao(int classificacao) {
        this.classificacao = classificacao;
    }

    public void setAvaliacao(double avaliacao) {
        this.avaliacao = avaliacao;
    }

    public void setData_inicio(LocalDate data_inicio) {
        this.data_inicio = data_inicio;
    }

    public void setData_fim(LocalDate data_fim) {
        this.data_fim = data_fim;
    }
    public int getDuracao() {
        return duracao;
    }

    public void setDuracao(int duracao) {
        this.duracao = duracao;
    }
}
