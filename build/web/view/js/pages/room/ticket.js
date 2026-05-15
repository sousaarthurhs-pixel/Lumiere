const precoAdulto = document.querySelector("main").getAttribute("data-value");;
const precoMeia = precoAdulto/2;

const qtdAdulto = document.getElementById("qtdAdulto");
const qtdMeia = document.getElementById("qtdMeia");
const id = document.querySelector("main").getAttribute("data-id");

const subtotalEl = document.getElementById("subtotal");
const descontoEl = document.getElementById("desconto");
const totalEl = document.getElementById("total");
const qtdIngressosEl = document.getElementById("qtdIngressos");

function calcularTotal() {
    let qtdA = parseInt(qtdAdulto.value);
    let qtdM = parseInt(qtdMeia.value);

    let subtotal = (qtdA * precoAdulto) + (qtdM * precoMeia);

    // Exemplo de desconto (pode ajustar depois)
    let desconto = 0;

    let total = subtotal - desconto;

    // Atualiza tela
    subtotalEl.innerText = `SubTotal: R$ ${subtotal.toFixed(2)}`;
    descontoEl.innerText = `Desconto: R$ ${desconto.toFixed(2)}`;
    totalEl.innerText = `Total a Pagar: R$ ${total.toFixed(2)}`;

    qtdIngressosEl.innerText = `${qtdA + qtdM} Ingresso(s)`;
}

// Eventos
qtdAdulto.addEventListener("change", calcularTotal);
qtdMeia.addEventListener("change", calcularTotal);

const btn = document.getElementById("btnContinuar");

btn.addEventListener("click", function (e) {
    e.preventDefault();

    const qtdAdulto = document.getElementById("qtdAdulto").value;
    const qtdMeia = document.getElementById("qtdMeia").value;

    const total = parseInt(qtdAdulto) + parseInt(qtdMeia);

    if (total === 0) {
        alert("Selecione pelo menos um ingresso!");
        return;
    }

    // Monta URL corretamente
    const url = `seats.jsp?id=${id}&qtdAdulto=${qtdAdulto}&qtdMeia=${qtdMeia}`;

    window.location.href = url;
});