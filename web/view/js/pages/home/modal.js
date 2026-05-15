const modal = document.getElementById("modal");
const modalClose = document.getElementById("modal-close");
const openButtons = document.querySelectorAll(".open-modal");

const modalTitle = document.getElementById("modal-title");
const modalDescription = document.getElementById("modal-description");
const modalBanner = document.getElementById("modal-banner-img");
const modalAge = document.getElementById("modal-age");
const modalScore = document.getElementById("modal-score");
const modalTrailer = document.getElementById("modal-trailer");
const modalBuy = document.getElementById("modal__body--buy");

openButtons.forEach(button => {
    button.addEventListener("click", (e) => {
        e.preventDefault();

        const card = button.closest(".movies__card");

        modalTitle.textContent = card.querySelector(".movies__info--title").textContent;
        modalDescription.textContent = card.querySelector(".movies__info--description").textContent;

        modalBanner.src = button.dataset.banner;
        modalAge.textContent = button.dataset.rating + " anos";
        modalScore.textContent = button.dataset.score;
        modalTrailer.src = button.dataset.trailer;
        modalBuy.href += button.dataset.id;

        modal.classList.add("active");
        document.body.style.overflow = "hidden";
    });
});

function closeModal() {
    modal.classList.remove("active");
    document.body.style.overflow = "auto";
    modalTrailer.src = "";
    modalBanner.src = "";
    
}

modalClose.addEventListener("click", closeModal);

modal.addEventListener("click", (e) => {
    if (e.target === modal)
        closeModal();
});

document.addEventListener("keydown", (e) => {
    if (e.key === "Escape")
        closeModal();
});

