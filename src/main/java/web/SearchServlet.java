package web;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import service.ReservationService;

import java.io.IOException;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private final ReservationService service = ReservationService.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String key = req.getParameter("key");
        String id = req.getParameter("id");

        if (key != null && !key.trim().isEmpty()) {
            req.setAttribute("results", service.searchByNameOrPhone(key.trim()));
        } else if (id != null && !id.trim().isEmpty()) {
            req.setAttribute("one", service.getById(id.trim()));
        }

        req.getRequestDispatcher("/app/search.jsp").forward(req, resp);
    }
}