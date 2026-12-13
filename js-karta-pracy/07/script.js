function oblicz() {
    let koszt = 0;
    if (document.getElementById("naprawa").checked) koszt += 100;
    if (document.getElementById("instalacja").checked) koszt += 80;
    if (document.getElementById("diagnostyka").checked) koszt += 50;
    if (document.getElementById("czyszczenie").checked) koszt += 70;
    if (document.getElementById("konfiguracja").checked) koszt += 120;
    document.getElementById("wynik").textContent = "Koszt usług: " + koszt + " zł";
}