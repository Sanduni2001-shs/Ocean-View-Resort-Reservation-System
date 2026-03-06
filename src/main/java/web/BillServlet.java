package web;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import service.ReservationService;

import java.io.IOException;

@WebServlet("/bill")
public class BillServlet extends HttpServlet {
    private final ReservationService service = ReservationService.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id != null && !id.trim().isEmpty()) {
            req.setAttribute("bill", service.billText(id.trim()));
            req.setAttribute("id", id.trim());
        }
        req.getRequestDispatcher("/app/bill.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String id = req.getParameter("id");
        if (id != null) service.saveBillToFile(id.trim());
        resp.sendRedirect(req.getContextPath() + "/app/bill.jsp?id=" + id + "&msg=Bill%20saved");
    }
}