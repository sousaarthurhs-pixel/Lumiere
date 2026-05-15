const links = document.querySelectorAll('.calendar__week--link');
const movies = document.querySelectorAll('.movies__card');
const noSessionsMessage = document.getElementById("no-sessions-message");

function carregarSessoes(data) {

    fetch(`../../../buscarSessoesPorDia?data=${data}`)
        .then(response => response.json())
        .then(data => {

            let temSessao = false; // 🔥 controle geral

            movies.forEach(movie => {
                const filmeId = movie.getAttribute("data-filme-id");
                const container = movie.querySelector(".movies__info--hours");

                container.innerHTML = "";

                if (data[filmeId]) {

                    temSessao = true; // 🔥 encontrou pelo menos um

                    movie.style.display = "flex";

                    data[filmeId].forEach(sessao => {
                        container.innerHTML += `
                            <a href="#" class="movies__info--hour">
                                ${sessao.hora}
                            </a>
                        `;
                    });

                } else {
                    movie.style.display = "none";
                }
            });

            // 🔥 mostra ou esconde mensagem
            if (temSessao) {
                noSessionsMessage.style.display = "none";
            } else {
                noSessionsMessage.style.display = "block";
            }
        })
        .catch(err => {
            console.error("Erro:", err);

            noSessionsMessage.style.display = "block";
            noSessionsMessage.innerHTML = "<p>Erro ao carregar sessões.</p>";
        });
}

// clique
links.forEach(link => {
    link.addEventListener('click', function (e) {
        e.preventDefault();

        links.forEach(item => item.classList.remove('active'));
        this.classList.add('active');

        const data = this.getAttribute("data-date");

        carregarSessoes(data);
    });
});

// auto load
window.addEventListener("DOMContentLoaded", () => {
    if (links.length > 0) {
        links[0].click();
    }
});