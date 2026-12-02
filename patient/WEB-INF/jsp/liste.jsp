<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, models.Patient" %>
<%
    String ctx = request.getContextPath();
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
    String message = (String) request.getAttribute("message");
    String cdnBase = "http://cdn.patient.local";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des patients - Hôpital</title>
</head>
<body>
    <h1>Liste des patients</h1>

    <% if (message != null && !message.isEmpty()) { %>
        <p style="color: green;"><strong><%= message %></strong></p>
    <% } %>

    <p>
        <a href="<%= ctx %>/form">+ Nouveau patient</a>
    </p>

    <table border="1" cellpadding="8" cellspacing="0">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Âge</th>
                <th>Téléphone</th>
                <th>QR Code</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <% if (patients != null && !patients.isEmpty()) {
               for (Patient p : patients) {
                   String qrUrl = cdnBase + "/patient/" + p.getId() + "/qrcode/" + p.getId() + ".png";
        %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getNom() %></td>
                <td><%= p.getPrenom() %></td>
                <td><%= p.getAge() %></td>
                <td><%= p.getTelephone() %></td>
                <td style="text-align: center;">
                    <a href="<%= qrUrl %>" target="_blank" title="Voir le QR code">
                        <img src="<%= qrUrl %>"
                             alt="QR code patient <%= p.getId() %>"
                             width="64" height="64"
                             onerror="this.style.display='none'; this.nextElementSibling.style.display='inline';" />
                        <span style="display: none; font-size: 0.85em; color: #666;">En attente...</span>
                    </a>
                </td>
                <td>
                    |
                    <a href="<%= ctx %>/edit?id=<%= p.getId() %>">Modifier</a>
                    |
                    <a href="<%= ctx %>/delete?id=<%= p.getId() %>"
                       onclick="return confirm('Supprimer ce patient ?');">Supprimer</a>
                </td>
            </tr>
        <%     }
           } else { %>
            <tr>
                <td colspan="7">Aucun patient enregistré.</td>
            </tr>
        <% } %>
        </tbody>
    </table>
</body>
</html>