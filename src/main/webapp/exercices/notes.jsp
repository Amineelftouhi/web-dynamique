<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Notes des étudiants</title>
</head>
<body>
    <h2>Liste des notes</h2>

    <%
        int[] notes = {15, 8, 12, 18, 6};
        int nbAdmis = 0;
    %>

    <ul>
    <%
        for (int note : notes) {
            if (note >= 10) {
                nbAdmis++;
    %>
        <li><%= note %> : Admis</li>
    <%
            } else {
    %>
        <li><%= note %> : Non admis</li>
    <%
            }
        }
    %>
    </ul>

    <p><strong>Nombre total d'étudiants admis : <%= nbAdmis %></strong></p>
</body>
</html>
