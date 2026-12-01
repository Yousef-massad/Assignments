import java.util.ArrayList;

public class Order {

    // Member variables
    private String name;
    private boolean ready;
    private ArrayList<Item> items;

    // Constructor
    public Order(String name) {
        this.name = name;
        this.ready = false;
        this.items = new ArrayList<Item>();
    }

    // Getters and setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public boolean isReady() {
        return ready;
    }

    public void setReady(boolean ready) {
        this.ready = ready;
    }

    public ArrayList<Item> getItems() {
        return items;
    }

    // Adds an item to this order
    public void addItem(Item item) {
        items.add(item);
    }

    public String getStatusMessage() {
        if (ready) {
            return "Your order is ready.";
        }
        return "Thank you for waiting. Your order will be ready soon.";
    }

    // Adds up the prices of all items in the order
    public double getOrderTotal() {
        double total = 0;
        for (int i = 0; i < items.size(); i++) {
            total += items.get(i).getPrice();
        }
        return total;
    }

    // Prints the customer name, every item, and the total
    public void display() {
        System.out.println("Customer Name: " + name);
        for (int i = 0; i < items.size(); i++) {
            Item item = items.get(i);
            System.out.println(item.getName() + " -- " + Item.formatPrice(item.getPrice()));
        }
        System.out.println("Total: " + Item.formatPrice(getOrderTotal()));
    }
}
