//dane: 7 produktów, 49.99 netto, vat23*, wartosć brutto wszystkich produktów ??
let iloscProduktow = 7;
let cenaNetto = 49.99;
let vat = 0.23;

let cenaBrutto = cenaNetto + (vat * cenaNetto); //cena brutto jednego produktu
let wartoscProduktowBrutto = iloscProduktow * cenaBrutto;

console.log(wartoscProduktowBrutto.toFixed(2));
