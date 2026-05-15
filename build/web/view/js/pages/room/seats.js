const fileiras = parseInt(document.querySelector("main").dataset.linha);

const colunas = parseInt(document.querySelector("main").dataset.coluna);


const cinema = document.getElementById("cinema");
const selecionadosEl = document.getElementById("selecionados");
const maxIngressosEl = document.getElementById("maxIngressos");

maxIngressosEl.innerText = maxIngressos;

let selecionados = [];

// Gerar assentos
for (let i = 1; i <= fileiras; i++) {
    let row = document.createElement("div");
    row.classList.add("fileira");

    for (let j = 1; j <= colunas; j++) {
        let seat = document.createElement("div");
        seat.classList.add("assento");

        seat.dataset.fileira = i;
        seat.dataset.coluna = j;

        // verificar se ocupado
        if (ocupados.includes(`${i}-${j}`)) {
            seat.classList.add("ocupado");
        }

        seat.addEventListener("click", () => {

            if (seat.classList.contains("ocupado"))
                return;

            let id = `${i}-${j}`;

            if (seat.classList.contains("selecionado")) {
                seat.classList.remove("selecionado");
                selecionados = selecionados.filter(s => s !== id);
            } else {
                if (selecionados.length >= maxIngressos) {
                    alert("Limite de ingressos atingido!");
                    return;
                }

                seat.classList.add("selecionado");
                selecionados.push(id);
            }

            atualizarResumo();
        });

        row.appendChild(seat);
    }

    cinema.appendChild(row);
}

function atualizarResumo() {
    selecionadosEl.innerText = selecionados.length;
}

// Botão continuar
document.getElementById("btnContinuar").addEventListener("click", () => {

    // validar quantidade correta
    if (selecionados.length !== maxIngressos) {

        alert(`Selecione exatamente ${maxIngressos} assentos!`);

        return;
    }

    // transforma array em string
    document.getElementById("assentosInput").value =
        selecionados.join(",");

    console.log(selecionados);

    // envia formulário
    document.getElementById("formCompra").submit();
});

document.getElementById("btnContinuar").addEventListener("click", () => {

    if (selecionados.length === 0) {
        alert("Selecione os assentos!");
        return;
    }

    document.getElementById("assentosInput").value = selecionados.join(",");

    document.getElementById("formCompra").submit();
}); 