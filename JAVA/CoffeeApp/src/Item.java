import java.util.Locale;

public class Item {

    // Member variables
    private String name;
    private double price;
    private int index; // position of this item in the kiosk menu

    // Constructor
    public Item(String name, double price) {
        this.name = name;
        this.price = price;
    }

    // Getters and setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getIndex() {
        return index;
    }

    public void setIndex(int index) {
        this.index = index;
    }

    // Formats a price like $2.00 (always two decimal places).
    // Locale.US makes sure the decimal separator is always a dot.
    public static String formatPrice(double amount) {
        return "$" + String.format(Locale.US, "%.2f", amount);
    }
}
