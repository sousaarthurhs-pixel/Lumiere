<%@page import="persistencia.ReservaBD"%>
<%@page import="persistencia.AssentoBD"%>
<%@page import="dominio.Assento"%>
<%@page import="dominio.Usuario"%>
<%@page import="dominio.Reserva"%>
<%@page import="persistencia.SalaBD"%>
<%@page import="persistencia.SessaoBD"%>
<%@page import="dominio.Sala"%>
<%@page import="dominio.Sessao"%>


<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

    if (usuario == null) {
        response.sendRedirect("../login/index.jsp");
        return;
    } else if (usuario.getTypeUser() == 1) {
        response.sendRedirect("../admin/index.jsp");
    }

    int sessaoId = Integer.parseInt(request.getParameter("sessao_id"));
    int qtdAdulto = Integer.parseInt(request.getParameter("qtdAdulto"));
    int qtdMeia = Integer.parseInt(request.getParameter("qtdMeia"));
    String[] assentos = request.getParameter("assentos").split(",");

    int totalIngressos = qtdAdulto + qtdMeia;

    if (assentos.length != totalIngressos) {
        throw new ServletException("Quantidade de assentos inválida");
    }

    Sessao sessao = SessaoBD.buscarSessao(sessaoId);

    Sala sala = SalaBD.buscarSala(sessao.getSala_id());

    for (String a : assentos) {
        String[] partes = a.split("-");
        int fileira = Integer.parseInt(partes[0]);
        int coluna = Integer.parseInt(partes[1]);
        
        Assento assento = new Assento();
        
        assento.setSala_id(sala.getId());
        assento.setSessao_id(sessaoId);
        assento.setUser_id(usuario.getId());
        assento.setColuna(coluna);
        assento.setFileira(fileira);
        
        AssentoBD.criarAssento(assento);
    }
    
        Reserva reserva = new Reserva();
        reserva.setUser_id(usuario.getId());
        reserva.setSala_id(sala.getId());
        reserva.setSessao_id(sessaoId);
        
        ReservaBD.criarReserva(reserva);
        
        response.sendRedirect("payment.jsp");
%>