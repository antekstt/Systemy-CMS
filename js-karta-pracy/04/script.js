function witaj() {
    let imie = document.getElementById("imie").value;
    let nazwisko = document.getElementById("nazwisko").value;
    let wiek = document.getElementById("wiek").value;
    document.getElementById("wynik").textContent = "Witaj " + imie + " " + nazwisko + ", masz " + wiek + " lat.";
}