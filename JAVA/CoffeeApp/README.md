# Coffee App (AXSOS Academy Java Assignment)

## Purpose

A terminal-based coffee ordering application with a retro (Apple II / Commodore 64 style) look.
It extends the earlier Cafe Java assignment, which was split into the classes `Item`, `Order` and `CoffeeKiosk`.
A customer types their name, picks menu items by index, and types `q` to finish the order.
The order details and total are then printed.

## Project Structure

```text
CoffeeApp/
├── README.md
└── src/
    ├── Item.java         // name, price and index of one menu item
    ├── Order.java        // customer name, list of items, total, display
    ├── CoffeeKiosk.java  // menu, orders, and the interactive methods
    └── Main.java         // entry point
```

- **Item**: member variables `name`, `price` and the new `int index` (with getter and setter).
- **Order**: customer name, `ArrayList<Item>` of items, `addItem`, `getOrderTotal` and `display`.
- **CoffeeKiosk**: `ArrayList<Item> menu`, `ArrayList<Order> orders`, and the methods
  `addMenuItem`, `displayMenu`, `newOrder` and the Ninja Bonus `addMenuItemByInput`.
- **Main**: creates the kiosk, adds the five default menu items with `addMenuItem`, and starts the app.

## How to Compile

You need a JDK (Java 8 or newer) so that the `javac` command is available.
Open a terminal inside the `CoffeeApp` folder.

macOS / Linux:

```bash
mkdir -p out
javac -d out src/*.java
```

Windows (Command Prompt):

```bat
mkdir out
javac -d out src\*.java
```

## How to Run

Run it from a real terminal (Terminal on macOS/Linux, Command Prompt or PowerShell on Windows):

```bash
java -cp out Main
```

Note about IDEs: `System.console()` returns `null` in many IDE consoles.
`CoffeeKiosk.readLine()` checks for this and automatically falls back to `Scanner(System.in)`,
so the app also works inside IntelliJ / Eclipse / VS Code consoles.

## How to Use

1. At the main prompt type `n` to start a new order, `a` to add a menu item (admin, Ninja Bonus), or `q` to quit.
2. For a new order, enter the customer name (it cannot be empty).
3. The menu is shown. Enter an item index (for example `1`) and press Enter. You can choose as many items as you like, including the same item more than once.
4. Type `q` to finish. The order details and total are printed.
5. You are back at the main prompt, so you can create another order.

Example menu:

```text
0 banana -- $2.00
1 coffee -- $1.50
2 latte -- $4.50
3 capuccino -- $3.00
4 muffin -- $4.00
```

Input handling:

- A valid index adds that item to the order.
- An index that is not in the menu (for example `99`) is rejected with a message.
- Text, decimals, negative numbers, very long numbers and empty input are rejected with a message and the app keeps asking.
- An empty customer name is rejected and asked again.
- If the input stream ends unexpectedly (for example the terminal is closed), the app exits cleanly.

Notes:

- If you quit an order without choosing any item, the order is still saved with a total of `$0.00`.
- For the Ninja Bonus (`a`), the price must look like `3` or `3.50`.
