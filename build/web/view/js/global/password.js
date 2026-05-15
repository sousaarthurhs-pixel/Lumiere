document.querySelectorAll('.toggle-password').forEach(icon => {

    function toggle() {
        const inputId = icon.getAttribute('data-target');
        const input = document.getElementById(inputId);

        icon.classList.add('active');
        setTimeout(() => icon.classList.remove('active'), 150);

        if (input.type === "password") {
            input.type = "text";
            icon.textContent = "visibility_off";
            icon.setAttribute("aria-label", "Esconder senha");
        } else {
            input.type = "password";
            icon.textContent = "visibility";
            icon.setAttribute("aria-label", "Mostrar senha");
        }
    }

    // Clique
    icon.addEventListener('click', toggle);

    // Acessibilidade via teclado (Enter ou Espaço)
    icon.addEventListener('keydown', function(e) {
        if (e.key === "Enter" || e.key === " ") {
            e.preventDefault();
            toggle();
        }
    });

});