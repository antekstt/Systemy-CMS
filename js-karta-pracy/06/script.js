//zad7
let kwota = 550;
let rabat = 0;

if (kwota >= 500) {
    rabat = kwota * 0.10;
} else if (kwota >= 200) {
    rabat = kwota * 0.05;
} else {
    rabat = 0;
}

console.log("kwota zakupu: " + kwota + " zł");
console.log("rabat: " + rabat.toFixed(2) + " zł");
console.log("kwota po rabacie: " + (kwota - rabat).toFixed(2) + " zł");

//zad8
let liczba = 45;

if (liczba >= 10 && liczba <= 100) {
    console.log("liczba " + liczba + " należy do przedzialu <10;100>");
} else {
    console.log("liczba " + liczba + " jest poza przedzialem.");
}
