function oblicz(){
let okres = Number(document.querySelector('input[name="okres"]:checked').value);
let abonament = Number(document.getElementById("abonament").value);

console.log("Koszt miesięczny wybranego pakietu: " + abonament + " zl");
console.log("Wybrany okres: " + okres + " miesięcy");
}