package web;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Reservation;
import service.ReservationService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/addReservation")
public class AddReservationServlet extends HttpServlet {
    private final ReservationService service = ReservationService.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("nextId", service.generateNextReservationId());
        req.getRequestDispatcher("/app/addReservation.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String id = req.getParameter("resId");
            String name = req.getParameter("name");
            String address = req.getParameter("address");
            String phone = req.getParameter("phone");
            String roomType = req.getParameter("roomType");
            String checkIn = req.getParameter("checkIn");
            int days = Integer.parseInt(req.getParameter("days"));

            if (id == null || name == null || address == null || phone == null || roomType == null || checkIn == null) {
                throw new IllegalArgumentException("Missing fields");
            }
            
            if (!phone.matches("\\d{10}")) {throw new IllegalArgumentException("Phone number must be exactly 10 digits");}
            if (days <= 0 || days > 60) throw new IllegalArgumentException("Days must be 1-60");

            LocalDate in = LocalDate.parse(checkIn);
            LocalDate out = in.plusDays(days);

            if (!service.isRoomAvailable(roomType, in, out, null)) {
                req.setAttribute("error", "No available " + roomType + " rooms for that date range.");
                req.setAttribute("nextId", service.generateNextReservationId());
                req.getRequestDispatcher("/app/addReservation.jsp").forward(req, resp);
                return;
            }

            Reservation r = new Reservation(id, name.trim(), address.trim(), phone.trim(), roomType, in.toString(), out.toString(), 1, 0, 0, 0);
            service.addReservation(r);

            // after save, ask meals + bill on next page
            resp.sendRedirect(req.getContextPath() + "/app/dashboard.jsp?msg=Reservation%20Saved%20(" + id + ")&lastId=" + id);

        } catch (Exception ex) {
            req.setAttribute("error", "Invalid input. Use YYYY-MM-DD and valid days/phone.");
            req.setAttribute("nextId", service.generateNextReservationId());
            req.getRequestDispatcher("/app/addReservation.jsp").forward(req, resp);
        }
    }
}