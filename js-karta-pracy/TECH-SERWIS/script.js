function oblicz() {
    let wynikEl = document.getElementById("wynik");
    let klient = document.getElementById("klient").value.trim();
    let tekstLiczba = document.getElementById("liczba").value;
    let liczba = Number(tekstLiczba);

    if (klient === "") {
        wynikEl.textContent = "Błąd: podaj imię i nazwisko klienta!";
        return;
    }

    if (tekstLiczba.trim() === "" || !Number.isInteger(liczba) || liczba <= 0) {
        wynikEl.textContent = "Błąd: liczba komputerów musi być dodatnią liczbą całkowitą!";
        return;
    }

    let suma = 0;
    if (document.getElementById("diagnostyka").checked) suma += 50;
    if (document.getElementById("instalacja").checked) suma += 120;
    if (document.getElementById("wirusy").checked) suma += 80;
    if (document.getElementById("czyszczenie").checked) suma += 70;
    if (document.getElementById("router").checked) suma += 100;

    if (suma === 0) {
        wynikEl.textContent = "Błąd: wybierz minimum jedną usługę!";
        return;
    }

    // Mnożenie przez liczbę komputerów
    suma = suma * liczba;

    // Tryb ekspresowy (+50%)
    let tryb = document.querySelector('input[name="tryb"]:checked').value;
    if (tryb === "ekspres") {
        suma = suma * 1.5;
    }

    // Rabat 10% od 3 komputerów (od kwoty wraz z dopłatą ekspresową)
    if (liczba >= 3) {
        suma = suma * 0.9;
    }

    // Dojazd (+40 zł jednorazowo po rabacie)
    if (document.getElementById("dojazd").checked) {
        suma += 40;
    }

    wynikEl.textContent = "Łączna kwota: " + suma.toFixed(2).replace(".", ",") + " zł";
}
