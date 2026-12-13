function tabliczka() {
    let n = Number(document.getElementById("liczba").value);
    let wynik = "";

    for (let i = 1; i <= 10; i++) {
        wynik += n + " x " + i + " = " + (n * i) + "<br>";
    }

    document.getElementById("wynik").innerHTML = wynik;
}