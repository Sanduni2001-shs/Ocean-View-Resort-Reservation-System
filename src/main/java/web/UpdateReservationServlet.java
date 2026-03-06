package web;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Reservation;
import service.ReservationService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/updateReservation")
public class UpdateReservationServlet extends HttpServlet {
    private final ReservationService service = ReservationService.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id != null) req.setAttribute("res", service.getById(id.trim()));
        req.getRequestDispatcher("/app/update.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String id = req.getParameter("id");
            String roomType = req.getParameter("roomType");
            String checkIn = req.getParameter("checkIn");
            int days = Integer.parseInt(req.getParameter("days"));
            String phone = req.getParameter("phone");

            Reservation existing = service.getById(id);
            if (existing == null) throw new IllegalArgumentException("Not found");

            LocalDate in = LocalDate.parse(checkIn);
            LocalDate out = in.plusDays(days);

            if (!service.isRoomAvailable(roomType, in, out, id)) {
                req.setAttribute("error", "No available rooms for that update range.");
                req.setAttribute("res", existing);
                req.getRequestDispatcher("/app/update.jsp").forward(req, resp);
                return;
            }

            if (phone != null && !phone.trim().isEmpty() && !phone.matches("\\d{10}")) {
                throw new IllegalArgumentException("Phone invalid");
            }

            service.updateReservation(id, roomType, in.toString(), out.toString(), phone);

            resp.sendRedirect(req.getContextPath() + "/app/update.jsp?id=" + id + "&msg=Updated%20successfully");

        } catch (Exception e) {
            req.setAttribute("error", "Invalid input. Check fields.");
            req.getRequestDispatcher("/app/update.jsp").forward(req, resp);
        }
    }
}