//zad11 - html + pobieranie r z inputu do dorobienia
function poleKola(r) {
    return Math.PI * r * r; //r * r bo r do kwadratu
}

console.log(poleKola(5).toFixed(2));

//zad12
function edytujTekst() {
    let akapit = document.getElementById("tekst");

    let kolor = document.getElementById("kolor").value;
    let rozmiar = document.getElementById("rozmiar").value;
    let wyrownanie = document.getElementById("wyrownanie").value;

    akapit.style.color = kolor;
    akapit.style.fontSize = rozmiar + "px"; // doklejamy "px", żeby CSS zrozumiał jednostkę
    akapit.style.textAlign = wyrownanie;
}
