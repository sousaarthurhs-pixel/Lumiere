function phoneMask(event) {
    let input = event.target;

    let valor = input.value.replace(/\D/g, '');
    valor = valor.substring(0, 11);

    if (valor.length <= 10) {
        valor = valor.replace(/^(\d{2})(\d)/g, '($1) $2');
        valor = valor.replace(/(\d{4})(\d)/, '$1-$2');
    } else {
        valor = valor.replace(/^(\d{2})(\d)/g, '($1) $2');
        valor = valor.replace(/(\d{5})(\d)/, '$1-$2');
    }

    input.value = valor;
}

document.addEventListener("input", function (event) {
    if (event.target.id === "phone") {
        phoneMask(event);
    }
});