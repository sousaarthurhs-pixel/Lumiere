const links = document.querySelectorAll('.calendar__week--link');
const roomContainer = document.querySelector(".room__session");
const filmeId = document.querySelector("main").getAttribute("data-filme-id");

function carregarSessao(data) {
    fetch(`../../../buscarSessao?data=${data}&filme_id=${filmeId}`)
        .then(response => response.json())
        .then(data => {
            roomContainer.innerHTML = "";
            console.log(data)
            if (data.hora) {
                
                roomContainer.innerHTML = `
                    <a href="../room/index.jsp?id=${data.id}" class="room__session--link">
                        ${data.hora}
                        
                    </a>
                `;
            } else {
                roomContainer.innerHTML = "<p>Sem sessões</p>";
            }
        })
        .catch(err => {
            console.error("Erro ao buscar sessão:", err);
            roomContainer.innerHTML = "<p>Erro ao carregar sessões</p>";
        });
}

links.forEach(link => {
    link.addEventListener('click', function (e) {
        e.preventDefault();

        links.forEach(item => item.classList.remove('active'));
        this.classList.add('active');

        const data = this.getAttribute("data-date");

        carregarSessao(data);
    });
});

window.addEventListener("DOMContentLoaded", () => {
    if (links.length > 0) {
        links[0].click();
    }
});