package tp11.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import tp11.model.Client;

public class CreerClientServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        Client client = new Client(
                lireChamp(request, "nom"),
                lireChamp(request, "prenom"),
                lireChamp(request, "telephone"),
                lireChamp(request, "email"));

        request.setAttribute("client", client);
        request.getRequestDispatcher("/infoClient.jsp").forward(request, response);
    }

    private String lireChamp(HttpServletRequest request, String nomChamp) {
        String valeur = request.getParameter(nomChamp);
        return valeur == null ? "" : valeur.trim();
    }
}
