package web;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Reservation;
import service.ReservationService;

import java.io.IOException;

@WebServlet("/meals")
public class MealsServlet extends HttpServlet {
    private final ReservationService service = ReservationService.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id != null && !id.trim().isEmpty()) {
            Reservation r = service.getById(id.trim());
            req.setAttribute("res", r);
        }
        req.getRequestDispatcher("/app/meals.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        try {
            String id = req.getParameter("id");
            int persons = Integer.parseInt(req.getParameter("persons"));
            boolean b = "on".equals(req.getParameter("breakfast"));
            boolean l = "on".equals(req.getParameter("lunch"));
            boolean d = "on".equals(req.getParameter("dinner"));

            boolean ok = service.updateMeals(id.trim(), persons, b, l, d);
            if (!ok) {
                req.setAttribute("error", "Reservation not found");
                req.getRequestDispatcher("/app/meals.jsp").forward(req, resp);
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/app/meals.jsp?id=" + id + "&msg=Meals%20updated");

        } catch (Exception ex) {
            req.setAttribute("error", "Invalid input");
            req.getRequestDispatcher("/app/meals.jsp").forward(req, resp);
        }
    }
}