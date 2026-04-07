<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Inscription Client</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css">
</head>
<body>
    <div class="page">
        <div class="card">
            <h1>Inscription Client</h1>
            <p class="subtitle">Remplissez les informations du client.</p>

            <form action="${pageContext.request.contextPath}/creerClient" method="post" class="form-grid">
                <label>
                    Nom
                    <input type="text" name="nom" required>
                </label>

                <label>
                    Prenom
                    <input type="text" name="prenom" required>
                </label>

                <label>
                    Telephone
                    <input type="tel" name="telephone" required>
                </label>

                <label>
                    E-mail
                    <input type="email" name="email" required>
                </label>

                <div class="form-actions">
                    <button type="submit">Valider l'inscription</button>
                    <a class="text-link" href="${pageContext.request.contextPath}/reservation.jsp">Aller vers Reservation</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
