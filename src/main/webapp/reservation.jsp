<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reservation</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css">
</head>
<body>
    <div class="page">
        <div class="card">
            <h1>Reservation</h1>
            <p class="subtitle">Saisissez les informations du client et de la reservation.</p>
            <% String messageErreur = (String) request.getAttribute("messageErreur"); %>
            <% if (messageErreur != null && !messageErreur.isEmpty()) { %>
                <p class="error-message"><%= messageErreur %></p>
            <% } %>

            <form action="${pageContext.request.contextPath}/creerReservation" method="post" class="form-grid">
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

                <label>
                    Type
                    <select name="type" required>
                        <option value="">Choisir</option>
                        <option value="Simple">Simple</option>
                        <option value="Double">Double</option>
                        <option value="Suite">Suite</option>
                    </select>
                </label>

                <label>
                    Prix
                    <input type="number" name="prix" min="0" step="0.01" required>
                </label>

                <label>
                    Vue
                    <select name="vue" required>
                        <option value="">Choisir</option>
                        <option value="Mer">Mer</option>
                        <option value="Piscine">Piscine</option>
                        <option value="Jardin">Jardin</option>
                    </select>
                </label>

                <div class="form-actions">
                    <button type="submit">Valider la reservation</button>
                    <a class="text-link" href="${pageContext.request.contextPath}/inscription.jsp">Retour Client</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
