package servlets;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/calcul")
public class CalculServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Récupérer les paramètres
        String produit = request.getParameter("produit");
        String prixHTTexte = request.getParameter("prixHT");
        String tvaTexte = request.getParameter("tva");

        // 2. Convertir String en double
        double prixHT = Double.parseDouble(prixHTTexte);
        double tva = Double.parseDouble(tvaTexte);

        // 3. Calculer le prix TTC
        double prixTTC = prixHT * (1 + tva / 100);

        // 4. Afficher le résultat
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<h1>Résultat</h1>");
        out.println("<p>Produit : " + produit + "</p>");
        out.println("<p>Prix HT : " + prixHT + " DH</p>");
        out.println("<p>TVA : " + tva + " %</p>");
        out.println("<p>Prix TTC : " + prixTTC + " DH</p>");
        out.println("<a href='calcul.jsp'>Retour</a>");
    }
}