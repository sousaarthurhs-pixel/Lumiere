const links = document.querySelectorAll(".main__tabBar--options");
const content = document.getElementById("content-area");
const sidebar = document.querySelector(".main__tabBar");
const toggle = document.querySelector(".navbar--menu");
const overlay = document.querySelector(".overlay");

let currentController = null;

links.forEach(link => {
    link.addEventListener("click", async (e) => {
        e.preventDefault();

        
        if (currentController) {
            currentController.abort();
        }

        currentController = new AbortController();
        const signal = currentController.signal;

        links.forEach(l => l.classList.remove("active"));
        link.classList.add("active");

        const page = link.getAttribute("data-page");
        content.innerHTML = "<p>Carregando...</p>";

        try {
            const response = await fetch(page, { signal });
            const html = await response.text();

            await new Promise(resolve => setTimeout(resolve, 1000));

        
            if (signal.aborted) return;

            content.innerHTML = html;

            sidebar.classList.remove("active");
            overlay.classList.remove("active");

        } catch (error) {
            if (error.name !== "AbortError") {
                content.innerHTML = "<p>Erro ao carregar página.</p>";
            }
        }
    });
});

window.addEventListener("DOMContentLoaded", () => {
    const activeLink = document.querySelector(".main__tabBar--options.active");

    if (activeLink) {
        activeLink.click();
    } else if (links.length > 0) {
        links[0].click();
    }
});

document.addEventListener("click", (e) => {
    const clicouDentroMenu = sidebar.contains(e.target);
    const clicouNoBotao = toggle.contains(e.target);

    if (!clicouDentroMenu && !clicouNoBotao) {
        sidebar.classList.remove("active");
        overlay.classList.remove("active");
    }
});

document.querySelectorAll(".main__tabBar--options").forEach(link => {
    link.addEventListener("click", function () {
        const page = this.getAttribute("data-page");

        fetch(page)
            .then(res => res.text())
            .then(html => {
                document.getElementById("content-area").innerHTML = html;
            });
    });
});


toggle.addEventListener("click", () => {
    sidebar.classList.toggle("active");
    overlay.classList.toggle("active");
});

overlay.addEventListener("click", () => {
    sidebar.classList.remove("active");
    overlay.classList.remove("active");
});