package com.example.ninjagold;

import java.io.Serializable;

// One line in the activities log: the text and whether it was a gain (green) or a loss (red).
public class Activity implements Serializable {

    private final String message;
    private final boolean win;

    public Activity(String message, boolean win) {
        this.message = message;
        this.win = win;
    }

    public String getMessage() {
        return message;
    }

    public boolean isWin() {
        return win;
    }
}
