<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>Formulaire de saisie tournee</h1>
    <form action="" method="post">
        <p>Livreur : <select name="livreur" id="">
            <option value=""></option>
        </select></p>

        <p>Moto : <select name="moto" id="">
            <option value=""></option>
        </select></p>

        <p>Depot : <select name="depot" id="">
            <option value=""></option>
        </select></p>

        <p>Zone : <select name="zone" id="">
            <option value=""></option>
        </select></p>

        <p>Date et Heure debut : <input type="datetime-local" name="debut"></p>
        <p>Date et Heure fin : <input type="datetime-local" name="fin"></p>
        <p>Montant de la recette : <input type="number" name="recette"></p>
        <p>Montant du carburant : <input type="number" name="carburant"></p>
        <p><input type="submit" value="Soumettre"></p>
    </form>
</body>
</html>