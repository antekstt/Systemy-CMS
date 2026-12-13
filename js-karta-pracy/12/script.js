//pliki jpg są puste, tylko placeholdery
let zdjecia = ["1.jpg", "2.jpg", "3.jpg", "4.jpg", "5.jpg"];
let indeks = 0;

function aktualizujWidok() {
    document.getElementById("zdjecie").src = zdjecia[indeks];
    document.getElementById("licznik").textContent = "Zdjęcie " + (indeks + 1) + " z " + zdjecia.length;
}

function nastepne() {
    indeks++;
    if (indeks >= zdjecia.length) indeks = 0;
    aktualizujWidok();
}

function poprzednie() {
    indeks--;
    if (indeks < 0) indeks = zdjecia.length - 1;
    aktualizujWidok();
}
