function gerarPDF() {

    const elemento = document.getElementById("ticket");

    const options = {
        margin: 0.5,
        filename: 'ingresso-lumiere.pdf',
        image: {type: 'jpeg', quality: 1},
        html2canvas: {scale: 2},
        jsPDF: {
            unit: 'in',
            format: 'letter',
            orientation: 'portrait'
        }
    };

    html2pdf().set(options).from(elemento).save();
}