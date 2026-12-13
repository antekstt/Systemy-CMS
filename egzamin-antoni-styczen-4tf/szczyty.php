<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Korona gór polskich</title>
    <link rel="stylesheet" href="styl.css">
</head>
<body>
    <header>
        <div id="header1">
            <img src="logo.png" alt="Logo">
        </div>
        <div id="header2">
            <h1>Korona Gór Polskich</h1>
        </div>
    </header>

    <main>
        <?php
        $polaczenie = mysqli_connect("localhost", "root", "", "korona");
        if ($polaczenie) {
            mysqli_set_charset($polaczenie, "utf8mb4");
            $id = isset($_GET['id']) ? (int)$_GET['id'] : 1;
            if ($id > 0) {
                $zapytanie3 = "SELECT plik, nazwa, wysokosc, pasmo, opis FROM szczyty JOIN opis ON opis.szczyty_id = szczyty.id WHERE szczyty.id = $id;";
                $wynik3 = mysqli_query($polaczenie, $zapytanie3);
                if ($wynik3 && $wiersz = mysqli_fetch_array($wynik3)) {
                    $plik = htmlspecialchars($wiersz['plik'], ENT_QUOTES, 'UTF-8');
                    $nazwa = htmlspecialchars($wiersz['nazwa'], ENT_QUOTES, 'UTF-8');
                    $wysokosc = (int)$wiersz['wysokosc'];
                    $pasmo = htmlspecialchars($wiersz['pasmo'], ENT_QUOTES, 'UTF-8');
                    $opis = htmlspecialchars($wiersz['opis'], ENT_QUOTES, 'UTF-8');
                    echo "<img src=\"$plik\" alt=\"szczyt\">";
                    echo "<h2>$nazwa</h2>";
                    echo "<h3>wysokość: $wysokosc metrów n.p.m.</h3>";
                    echo "<h3>pasmo górskie: $pasmo</h3>";
                    echo "<p>$opis</p>";
                }
            }
        }
        ?>
    </main>

    <section>
        <?php
        if ($polaczenie) {
            $zapytanie2 = "SELECT plik, nazwa FROM szczyty LIMIT 10;";
            $wynik2 = mysqli_query($polaczenie, $zapytanie2);
            if ($wynik2) {
                while ($wiersz = mysqli_fetch_array($wynik2)) {
                    $plik = htmlspecialchars($wiersz['plik'], ENT_QUOTES, 'UTF-8');
                    $nazwa = htmlspecialchars($wiersz['nazwa'], ENT_QUOTES, 'UTF-8');
                    echo "<img src=\"$plik\" alt=\"$nazwa\" class=\"miniatury\">";
                }
            }
            mysqli_close($polaczenie);
        }
        ?>
    </section>

    <footer>
        <div id="footer1">
            <h3>Kontakt</h3>
            <ul>
                <li>Zadzwoń do nas: 111 222 333</li>
                <li><a href="mailto:korona@gory.pl">Napisz do nas</a></li>
            </ul>
        </div>
        <div id="footer2">
            <h3>&#169; Wykonane przez: Antoni Styczeń 4TF</h3>
        </div>
    </footer>
</body>
</html>
