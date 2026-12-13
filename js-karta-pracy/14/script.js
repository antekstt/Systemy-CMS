function aktualizujLicznik() {
    let ile = document.getElementById("lista").children.length;
    document.getElementById("licznik").textContent = "liczba zadań: " + ile;
}

function dodaj() {
    let pole = document.getElementById("zadanie");
    let tekst = pole.value.trim();
    if (tekst === "") return;

    let element = document.createElement("li");
    element.textContent = tekst + " ";

    let przycisk = document.createElement("button");
    przycisk.textContent = "usun";
    przycisk.onclick = function() {
        element.remove();
        aktualizujLicznik();
    };

    element.appendChild(przycisk);
    document.getElementById("lista").appendChild(element);
    pole.value = "";
    aktualizujLicznik();
}
