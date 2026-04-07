package tp11.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import tp11.model.Client;
import tp11.model.Reservation;

public class CreerReservationServlet extends HttpServlet {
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

        double prix = 0.0;
        String prixBrut = lireChamp(request, "prix");
        if (!prixBrut.isEmpty()) {
            try {
                prix = Double.parseDouble(prixBrut);
            } catch (NumberFormatException e) {
                request.setAttribute("messageErreur", "Le prix saisi est invalide.");
                request.getRequestDispatcher("/reservation.jsp").forward(request, response);
                return;
            }
        }

        Reservation reservation = new Reservation(
                client,
                lireChamp(request, "type"),
                prix,
                lireChamp(request, "vue"));

        request.setAttribute("reservation", reservation);
        request.getRequestDispatcher("/infoReservation.jsp").forward(request, response);
    }

    private String lireChamp(HttpServletRequest request, String nomChamp) {
        String valeur = request.getParameter(nomChamp);
        return valeur == null ? "" : valeur.trim();
    }
}
