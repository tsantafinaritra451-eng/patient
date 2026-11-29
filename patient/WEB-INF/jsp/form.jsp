<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="models.Patient" %>
        <% String ctx=request.getContextPath(); Patient patient=(Patient) request.getAttribute("patient"); if
            (patient==null) { patient=new Patient(); } boolean isEdit=patient.getId()> 0;
            %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>
                    <%= isEdit ? "Modifier un patient" : "Nouveau patient" %> - Hôpital
                </title>
            </head>

            <body>
                <h1>
                    <%= isEdit ? "Modifier le patient #" + patient.getId() : "Ajouter un patient" %>
                </h1>

                <form action="<%= ctx %>/save" method="post">
                    <% if (isEdit) { %>
                        <input type="hidden" name="id" value="<%= patient.getId() %>">
                        <% } %>

                            <div>
                                <label for="nom">Nom :</label><br>
                                <input type="text" id="nom" name="nom"
                                    value="<%= patient.getNom() != null ? patient.getNom() : "" %>" required>
                            </div>
                            <br>

                            <div>
                                <label for="prenom">Prénom :</label><br>
                                <input type="text" id="prenom" name="prenom"
                                    value="<%= patient.getPrenom() != null ? patient.getPrenom() : "" %>" required>
                            </div>
                            <br>

                            <div>
                                <label for="age">Âge :</label><br>
                                <input type="number" id="age" name="age"
                                    value="<%= patient.getAge() != null ? patient.getAge() : "" %>">
                            </div>
                            <br>

                            <div>
                                <label for="telephone">Téléphone :</label><br>
                                <input type="text" id="telephone" name="telephone"
                                    value="<%= patient.getTelephone() != null ? patient.getTelephone() : "" %>">
                            </div>
                            <br>

                            <button type="submit">
                                <%= isEdit ? "Mettre à jour" : "Enregistrer" %>
                            </button>
                            <a href="<%= ctx %>/list">Annuler</a>
                </form>
            </body>

            </html>