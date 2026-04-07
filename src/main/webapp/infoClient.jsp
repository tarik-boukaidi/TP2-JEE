<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="tp11.model.Client" %>
<%
Client client = (Client) request.getAttribute("client");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Informations Client</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css">
</head>
<body>
    <div class="page">
        <div class="card">
            <h1>Informations du Client</h1>
            <p class="subtitle">Recapitulatif des donnees saisies.</p>

            <table class="info-table">
                <tr><th>Nom</th><td><%= client != null ? client.getNom() : "" %></td></tr>
                <tr><th>Prenom</th><td><%= client != null ? client.getPrenom() : "" %></td></tr>
                <tr><th>Telephone</th><td><%= client != null ? client.getTelephone() : "" %></td></tr>
                <tr><th>E-mail</th><td><%= client != null ? client.getEmail() : "" %></td></tr>
            </table>

            <div class="actions">
                <a class="button" href="${pageContext.request.contextPath}/inscription.jsp">Nouvelle inscription</a>
                <a class="button button-alt" href="${pageContext.request.contextPath}/reservation.jsp">Faire une reservation</a>
            </div>
        </div>
    </div>
</body>
</html>
