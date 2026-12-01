public class Main {

    public static void main(String[] args) {

        CoffeeKiosk kiosk = new CoffeeKiosk();

        // Default menu, added with addMenuItem
        kiosk.addMenuItem("banana", 2.00);
        kiosk.addMenuItem("coffee", 1.50);
        kiosk.addMenuItem("latte", 4.50);
        kiosk.addMenuItem("capuccino", 3.00);
        kiosk.addMenuItem("muffin", 4.00);

        // Retro terminal banner
        System.out.println("================================================");
        System.out.println("   **** AXSOS COFFEE KIOSK  V1.0 ****");
        System.out.println();
        System.out.println("   64K RAM SYSTEM   38911 BASIC BYTES FREE");
        System.out.println("   READY.");
        System.out.println("================================================");

        String choice = "";
        while (!choice.equals("q")) {
            System.out.println();
            System.out.println("Type n for a new order, a to add a menu item (admin), or q to quit:");
            choice = kiosk.readLine().toLowerCase();

            if (choice.equals("n")) {
                kiosk.newOrder();
            } else if (choice.equals("a")) {
                kiosk.addMenuItemByInput();
            } else if (!choice.equals("q")) {
                System.out.println("Unknown option. Please type n, a, or q.");
            }
        }

        System.out.println();
        System.out.println("Orders taken this session: " + kiosk.getOrders().size());
        System.out.println("Goodbye!");
    }
}
