function sprawdz() {
    let imie = document.getElementById("imie").value.trim();
    let email = document.getElementById("email").value.trim();
    let haslo = document.getElementById("haslo").value;

    if (imie === "") {
        alert("imie nie może być puste");
        return;
    }
    if (!email.includes("@")) {
        alert("niepoprawny adres email");
        return;
    }
    if (haslo.length < 8) {
        alert("haslo musi mieć minimum 8 znakow");
        return;
    }

    alert("dane sa poprawne");
}
