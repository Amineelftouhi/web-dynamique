<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Calcul du prix TTC</title>
</head>
<body>
    <h2>Calculer le prix TTC d'un produit</h2>

    <form action="calcul" method="get">
        <label for="produit">Nom du produit :</label>
        <input type="text" id="produit" name="produit" required>
        <br><br>

        <label for="prixHT">Prix HT :</label>
        <input type="number" id="prixHT" name="prixHT" step="0.01" min="0" required>
        <br><br>

        <label for="tva">Taux de TVA (%) :</label>
        <input type="number" id="tva" name="tva" step="0.01" min="0" required>
        <br><br>

        <button type="submit">Calculer</button>
    </form>
</body>
</html>