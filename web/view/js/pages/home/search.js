const searchBtn = document.getElementById("search-btn");
const searchContainer = document.getElementById("search-container");
const searchInput = document.getElementById("search-input");
const searchSubmit = document.getElementById("search-submit");

searchBtn.addEventListener("click", () => {
    searchContainer.classList.toggle("active");

    if (searchContainer.classList.contains("active")) {
        setTimeout(() => {
            searchInput.focus();
        }, 300);
    }
});

// Botão pesquisar
searchSubmit.addEventListener("click", () => {
    const value = searchInput.value.trim();
    if (value !== "") {
        console.log("Pesquisar por:", value);
        // Aqui você colocará sua função de busca
    }
});