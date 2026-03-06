package model;

public class Reservation {
    private String reservationNo;
    private String guestName;
    private String address;
    private String contactNumber;
    private String roomType;
    private String checkInDate;   // YYYY-MM-DD
    private String checkOutDate;  // YYYY-MM-DD

    // Meal plan (per day per person)
    private int mealPersons;
    private int breakfastSelected; // 1/0
    private int lunchSelected;     // 1/0
    private int dinnerSelected;    // 1/0

    public Reservation(String reservationNo, String guestName, String address,
                       String contactNumber, String roomType,
                       String checkInDate, String checkOutDate,
                       int mealPersons, int breakfastSelected, int lunchSelected, int dinnerSelected) {
        this.reservationNo = reservationNo;
        this.guestName = guestName;
        this.address = address;
        this.contactNumber = contactNumber;
        this.roomType = roomType;
        this.checkInDate = checkInDate;
        this.checkOutDate = checkOutDate;
        this.mealPersons = mealPersons;
        this.breakfastSelected = breakfastSelected;
        this.lunchSelected = lunchSelected;
        this.dinnerSelected = dinnerSelected;
    }

    public Reservation(String reservationNo, String guestName, String address,
                       String contactNumber, String roomType,
                       String checkInDate, String checkOutDate) {
        this(reservationNo, guestName, address, contactNumber, roomType, checkInDate, checkOutDate, 0, 0, 0, 0);
    }

    public String getReservationNo() { return reservationNo; }
    public String getGuestName() { return guestName; }
    public String getAddress() { return address; }
    public String getContactNumber() { return contactNumber; }
    public String getRoomType() { return roomType; }
    public String getCheckInDate() { return checkInDate; }
    public String getCheckOutDate() { return checkOutDate; }

    public int getMealPersons() { return mealPersons; }
    public int getBreakfastSelected() { return breakfastSelected; }
    public int getLunchSelected() { return lunchSelected; }
    public int getDinnerSelected() { return dinnerSelected; }

    public void setRoomType(String roomType) { this.roomType = roomType; }
    public void setCheckInDate(String checkInDate) { this.checkInDate = checkInDate; }
    public void setCheckOutDate(String checkOutDate) { this.checkOutDate = checkOutDate; }
    public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }

    public void setMealPersons(int mealPersons) { this.mealPersons = mealPersons; }
    public void setBreakfastSelected(int v) { this.breakfastSelected = v; }
    public void setLunchSelected(int v) { this.lunchSelected = v; }
    public void setDinnerSelected(int v) { this.dinnerSelected = v; }

    // 11 fields
    public String toFileLine() {
        return reservationNo + "|" + guestName + "|" + address + "|" + contactNumber + "|" +
               roomType + "|" + checkInDate + "|" + checkOutDate + "|" +
               mealPersons + "|" + breakfastSelected + "|" + lunchSelected + "|" + dinnerSelected;
    }

    // supports old 7-field lines too
    public static Reservation fromFileLine(String line) {
        String[] p = line.split("\\|");
        if (p.length == 7) {
            return new Reservation(p[0], p[1], p[2], p[3], p[4], p[5], p[6]);
        }
        if (p.length == 11) {
            return new Reservation(
                p[0], p[1], p[2], p[3], p[4], p[5], p[6],
                parseIntSafe(p[7]), parseIntSafe(p[8]), parseIntSafe(p[9]), parseIntSafe(p[10])
            );
        }
        return null;
    }

    private static int parseIntSafe(String s) {
        try { return Integer.parseInt(s.trim()); } catch (Exception e) { return 0; }
    }
}