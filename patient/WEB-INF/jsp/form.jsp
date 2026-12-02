<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="models.Patient" %>
<%
    String ctx = request.getContextPath();
    Patient patient = (Patient) request.getAttribute("patient");
    if (patient == null) {
        patient = new Patient();
    }
    boolean isEdit = patient.getId() != null && patient.getId() > 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifier patient" : "Nouveau patient" %></title>
</head>
<body>
    <h2><%= isEdit ? "Modifier un patient" : "Ajouter un patient" %></h2>

    <form action="<%= ctx %>/save" method="post">
        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= patient.getId() %>">
        <% } %>

        <p>
            <label>Nom :</label><br>
            <input type="text" name="nom" value="<%= patient.getNom() != null ? patient.getNom() : "" %>" required>
        </p>

        <p>
            <label>Prénom :</label><br>
            <input type="text" name="prenom" value="<%= patient.getPrenom() != null ? patient.getPrenom() : "" %>" required>
        </p>

        <p>
            <label>Âge :</label><br>
            <input type="text" name="age" value="<%= patient.getAge() != null ? patient.getAge() : "" %>">
        </p>

        <p>
            <label>Téléphone :</label><br>
            <input type="text" name="telephone" value="<%= patient.getTelephone() != null ? patient.getTelephone() : "" %>">
        </p>

        <button type="submit">Enregistrer</button>
        <a href="<%= ctx %>/list">Annuler</a>
    </form>
</body>
</html>