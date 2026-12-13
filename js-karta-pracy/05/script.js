function dodaj() {
    let tekstA = document.getElementById("a").value;
    let tekstB = document.getElementById("b").value;

    if (tekstA === "" || tekstB === "") {
        document.getElementById("wynik").textContent = "uzupełnij pola";
        return;
    }

    let a = Number(tekstA);
    let b = Number(tekstB);

    if (!Number.isFinite(a) || !Number.isFinite(b)) {
        document.getElementById("wynik").textContent = "niepoprawne liczby";
        return;
    }

    document.getElementById("wynik").textContent = "Wynik: " + (a + b);
}

function odejmij() {
    let tekstA = document.getElementById("a").value;
    let tekstB = document.getElementById("b").value;

    if (tekstA === "" || tekstB === "") {
        document.getElementById("wynik").textContent = "uzupełnij pola";
        return;
    }

    let a = Number(tekstA);
    let b = Number(tekstB);

    if (!Number.isFinite(a) || !Number.isFinite(b)) {
        document.getElementById("wynik").textContent = "niepoprawne liczby";
        return;
    }

    document.getElementById("wynik").textContent = "Wynik: " + (a - b);
}

function pomnoz() {
    let tekstA = document.getElementById("a").value;
    let tekstB = document.getElementById("b").value;

    if (tekstA === "" || tekstB === "") {
        document.getElementById("wynik").textContent = "uzupełnij pola";
        return;
    }

    let a = Number(tekstA);
    let b = Number(tekstB);

    if (!Number.isFinite(a) || !Number.isFinite(b)) {
        document.getElementById("wynik").textContent = "niepoprawne liczby";
        return;
    }

    document.getElementById("wynik").textContent = "Wynik: " + (a * b);
}

function podziel() {
    let tekstA = document.getElementById("a").value;
    let tekstB = document.getElementById("b").value;

    if (tekstA === "" || tekstB === "") {
        document.getElementById("wynik").textContent = "uzupełnij pola";
        return;
    }

    let a = Number(tekstA);
    let b = Number(tekstB);

    if (!Number.isFinite(a) || !Number.isFinite(b)) {
        document.getElementById("wynik").textContent = "niepoprawne liczby";
        return;
    }

    if (b === 0) {
        document.getElementById("wynik").textContent = "nie mozna dzielic przez zero";
        return;
    }

    document.getElementById("wynik").textContent = "Wynik: " + (a / b);
}
