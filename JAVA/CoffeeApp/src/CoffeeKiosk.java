import java.util.ArrayList;
import java.util.Scanner;

public class CoffeeKiosk {

    // Member variables
    private ArrayList<Item> menu;
    private ArrayList<Order> orders;
    private Scanner scanner; // used when System.console() is not available

    // Constructor: both lists start empty
    public CoffeeKiosk() {
        menu = new ArrayList<Item>();
        orders = new ArrayList<Order>();
        scanner = new Scanner(System.in);
    }

    public ArrayList<Item> getMenu() {
        return menu;
    }

    public ArrayList<Order> getOrders() {
        return orders;
    }

    // Creates an Item, gives it an index equal to its position in the menu, and adds it
    public void addMenuItem(String name, double price) {
        Item item = new Item(name, price);
        item.setIndex(menu.size());
        menu.add(item);
    }

    // Prints every menu item as: index name -- $price
    public void displayMenu() {
        for (int i = 0; i < menu.size(); i++) {
            Item item = menu.get(i);
            System.out.println(item.getIndex() + " " + item.getName() + " -- " + Item.formatPrice(item.getPrice()));
        }
    }

    // Main interactive method: takes one complete order
    public void newOrder() {

        System.out.println("Please enter customer name for new order:");
        String name = readLine();
        while (name.equals("")) {
            System.out.println("Customer name cannot be empty. Please enter customer name for new order:");
            name = readLine();
        }

        // Create a new order with the given name, then show the menu
        Order order = new Order(name);
        displayMenu();

        System.out.println("Please enter a menu item index or q to quit:");
        String itemNumber = readLine().toLowerCase();

        while (!itemNumber.equals("q")) {

            if (itemNumber.equals("")) {
                System.out.println("You did not enter anything.");
            } else if (!isWholeNumber(itemNumber)) {
                System.out.println("\"" + itemNumber + "\" is not a valid number.");
            } else {
                int index = Integer.parseInt(itemNumber);
                // Only touch the ArrayList when the index is inside it
                if (index >= 0 && index < menu.size()) {
                    Item item = menu.get(index);
                    order.addItem(item);
                    System.out.println("Added: " + item.getName() + " -- " + Item.formatPrice(item.getPrice()));
                } else {
                    System.out.println("There is no menu item with index " + index + ".");
                }
            }

            System.out.println("Please enter a menu item index or q to quit:");
            itemNumber = readLine().toLowerCase();
        }

        orders.add(order);

        System.out.println();
        System.out.println("---- Order Details ----");
        order.display();
        System.out.println("-----------------------");
    }

    // Ninja Bonus: an administrator adds a new menu item from the terminal
    public void addMenuItemByInput() {

        System.out.println("Admin: please enter the new menu item name:");
        String name = readLine();
        if (name.equals("")) {
            System.out.println("Item name cannot be empty. Nothing was added.");
            return;
        }

        System.out.println("Please enter the price for " + name + " (for example 3.50):");
        String priceText = readLine();
        if (!isValidPrice(priceText)) {
            System.out.println("\"" + priceText + "\" is not a valid price. Nothing was added.");
            return;
        }

        double price = Double.parseDouble(priceText);
        addMenuItem(name, price);
        System.out.println("Added to menu: " + name + " -- " + Item.formatPrice(price));
    }

    // Reads one line from the terminal and removes extra spaces.
    // System.console() is null in many IDE consoles, so we fall back to Scanner.
    public String readLine() {
        String line = null;
        if (System.console() != null) {
            line = System.console().readLine();
        } else if (scanner.hasNextLine()) {
            line = scanner.nextLine();
        }

        if (line == null) {
            // No more input (for example the terminal was closed), so stop cleanly.
            System.out.println();
            System.out.println("Input ended. Goodbye!");
            System.exit(0);
        }
        return line.trim();
    }

    // True only if the text is 1 to 9 digits (9 keeps it safe for Integer.parseInt)
    private boolean isWholeNumber(String text) {
        if (text.length() == 0 || text.length() > 9) {
            return false;
        }
        for (int i = 0; i < text.length(); i++) {
            if (!Character.isDigit(text.charAt(i))) {
                return false;
            }
        }
        return true;
    }

    // True if the text looks like 3 or 3.50 (digits with at most one dot)
    private boolean isValidPrice(String text) {
        if (text.length() == 0 || text.length() > 9) {
            return false;
        }
        int dots = 0;
        int digits = 0;
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c == '.') {
                dots++;
            } else if (Character.isDigit(c)) {
                digits++;
            } else {
                return false;
            }
        }
        return dots <= 1 && digits >= 1;
    }
}
