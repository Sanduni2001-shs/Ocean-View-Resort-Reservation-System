package service;

import model.Reservation;

import java.io.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.*;

public class ReservationService {
    private static ReservationService instance;

    // store in user home (safe on Tomcat)
    private final File dataDir = new File(System.getProperty("user.home"), "OceanViewData");
    private final File reservationsFile = new File(dataDir, "reservations.txt");

    private final Map<String, Reservation> reservations = new HashMap<>();
    private final Map<String, Integer> roomCapacities = new HashMap<>();

    private ReservationService() {
        roomCapacities.put("Single", 5);
        roomCapacities.put("Double", 3);
        roomCapacities.put("Deluxe", 2);
        if (!dataDir.exists()) dataDir.mkdirs();
        loadFromFile();
    }

    public static synchronized ReservationService getInstance() {
        if (instance == null) instance = new ReservationService();
        return instance;
    }

    // Meal prices (per person per day)
    public double breakfastPrice() { return 1500; }
    public double lunchPrice() { return 2500; }
    public double dinnerPrice() { return 3000; }

    // Room rates per night
    public double roomRate(String roomType) {
        switch (roomType) {
            case "Single": return 12000;
            case "Double": return 18000;
            case "Deluxe": return 25000;
            default: return 15000;
        }
    }

    // Auto ID
    public synchronized String generateNextReservationId() {
        int max = 0;
        for (String id : reservations.keySet()) {
            if (id != null && id.startsWith("RES")) {
                try {
                    int num = Integer.parseInt(id.substring(3));
                    if (num > max) max = num;
                } catch (Exception ignored) {}
            }
        }
        return String.format("RES%04d", max + 1);
    }

    // Availability check (date overlap)
    public boolean isRoomAvailable(String roomType, LocalDate start, LocalDate end, String excludeResId) {
        int capacity = roomCapacities.getOrDefault(roomType, 0);
        int used = 0;

        for (Reservation r : reservations.values()) {
            if (excludeResId != null && r.getReservationNo().equals(excludeResId)) continue;
            if (!r.getRoomType().equals(roomType)) continue;

            LocalDate rs = LocalDate.parse(r.getCheckInDate());
            LocalDate re = LocalDate.parse(r.getCheckOutDate());

            boolean overlap = start.isBefore(re) && rs.isBefore(end);
            if (overlap) used++;
        }
        return used < capacity;
    }

    // CRUD
    public synchronized void addReservation(Reservation r) {
        reservations.put(r.getReservationNo(), r);
        saveToFile();
    }

    public Reservation getById(String id) { return reservations.get(id); }

    public synchronized boolean deleteById(String id) {
        if (!reservations.containsKey(id)) return false;
        reservations.remove(id);
        saveToFile();
        return true;
    }

    public synchronized void updateReservation(String id, String roomType, String checkIn, String checkOut, String phone) {
        Reservation r = reservations.get(id);
        if (r == null) return;
        r.setRoomType(roomType);
        r.setCheckInDate(checkIn);
        r.setCheckOutDate(checkOut);
        if (phone != null && !phone.isEmpty()) r.setContactNumber(phone);
        saveToFile();
    }

    public synchronized boolean updateMeals(String resId, int persons, boolean breakfast, boolean lunch, boolean dinner) {
        Reservation r = reservations.get(resId);
        if (r == null) return false;

        r.setMealPersons(Math.max(1, persons));
        r.setBreakfastSelected(breakfast ? 1 : 0);
        r.setLunchSelected(lunch ? 1 : 0);
        r.setDinnerSelected(dinner ? 1 : 0);

        saveToFile();
        return true;
    }

    public List<Reservation> searchByNameOrPhone(String key) {
        String k = key.toLowerCase();
        List<Reservation> list = new ArrayList<>();
        for (Reservation r : reservations.values()) {
            if (r.getGuestName().toLowerCase().contains(k) || r.getContactNumber().contains(key)) {
                list.add(r);
            }
        }
        list.sort(Comparator.comparing(Reservation::getReservationNo));
        return list;
    }

    // Billing
    public long nights(Reservation r) {
        return ChronoUnit.DAYS.between(LocalDate.parse(r.getCheckInDate()), LocalDate.parse(r.getCheckOutDate()));
    }

    public double mealTotal(Reservation r) {
        long n = nights(r);
        int persons = Math.max(1, r.getMealPersons());

        double daily =
            (r.getBreakfastSelected() == 1 ? breakfastPrice() : 0) +
            (r.getLunchSelected() == 1 ? lunchPrice() : 0) +
            (r.getDinnerSelected() == 1 ? dinnerPrice() : 0);

        return n * persons * daily;
    }

    public String billText(String resId) {
        Reservation r = reservations.get(resId);
        if (r == null) return "Reservation not found.";

        long n = nights(r);
        double roomTotal = n * roomRate(r.getRoomType());
        double meals = mealTotal(r);
        double grand = roomTotal + meals;

        return "Reservation: " + r.getReservationNo() + "\n" +
               "Guest: " + r.getGuestName() + "\n" +
               "Room: " + r.getRoomType() + "\n" +
               "Check-in: " + r.getCheckInDate() + "\n" +
               "Check-out: " + r.getCheckOutDate() + "\n" +
               "Nights: " + n + "\n" +
               "Room Total: " + roomTotal + "\n\n" +
               "Meal Persons: " + Math.max(1, r.getMealPersons()) + "\n" +
               "Breakfast: " + (r.getBreakfastSelected()==1 ? "YES":"NO") + " ("+breakfastPrice()+")\n" +
               "Lunch: " + (r.getLunchSelected()==1 ? "YES":"NO") + " ("+lunchPrice()+")\n" +
               "Dinner: " + (r.getDinnerSelected()==1 ? "YES":"NO") + " ("+dinnerPrice()+")\n" +
               "Meal Total: " + meals + "\n\n" +
               "GRAND TOTAL: " + grand + "\n";
    }

    public boolean saveBillToFile(String resId) {
        Reservation r = reservations.get(resId);
        if (r == null) return false;

        File bill = new File(dataDir, "bill_" + r.getReservationNo() + ".txt");
        try (PrintWriter pw = new PrintWriter(new FileWriter(bill))) {
            pw.println(billText(resId));
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    // File IO
    private synchronized void loadFromFile() {
        if (!reservationsFile.exists()) return;

        try (BufferedReader br = new BufferedReader(new FileReader(reservationsFile))) {
            String line;
            while ((line = br.readLine()) != null) {
                Reservation r = Reservation.fromFileLine(line);
                if (r != null) reservations.put(r.getReservationNo(), r);
            }
        } catch (IOException ignored) {}
    }

    private synchronized void saveToFile() {
        try (PrintWriter pw = new PrintWriter(new FileWriter(reservationsFile))) {
            for (Reservation r : reservations.values()) {
                pw.println(r.toFileLine());
            }
        } catch (IOException ignored) {}
    }
}