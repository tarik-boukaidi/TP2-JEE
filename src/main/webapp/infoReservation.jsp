<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="tp11.model.Reservation" %>
<%@ page import="java.util.Locale" %>
<%
Reservation reservation = (Reservation) request.getAttribute("reservation");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Informations Reservation</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css">
</head>
<body>
    <div class="page">
        <div class="card">
            <h1>Informations de la Reservation</h1>
            <p class="subtitle">Recapitulatif de la demande enregistree.</p>

            <table class="info-table">
                <tr><th>Nom</th><td><%= reservation != null ? reservation.getClient().getNom() : "" %></td></tr>
                <tr><th>Prenom</th><td><%= reservation != null ? reservation.getClient().getPrenom() : "" %></td></tr>
                <tr><th>Telephone</th><td><%= reservation != null ? reservation.getClient().getTelephone() : "" %></td></tr>
                <tr><th>E-mail</th><td><%= reservation != null ? reservation.getClient().getEmail() : "" %></td></tr>
                <tr><th>Type</th><td><%= reservation != null ? reservation.getType() : "" %></td></tr>
                <tr><th>Prix</th><td><%= reservation != null ? String.format(Locale.US, "%.2f", reservation.getPrix()) : "" %> DH</td></tr>
                <tr><th>Vue</th><td><%= reservation != null ? reservation.getVue() : "" %></td></tr>
            </table>

            <div class="actions">
                <a class="button" href="${pageContext.request.contextPath}/reservation.jsp">Nouvelle reservation</a>
                <a class="button button-alt" href="${pageContext.request.contextPath}/inscription.jsp">Espace Client</a>
            </div>
        </div>
    </div>
</body>
</html>
