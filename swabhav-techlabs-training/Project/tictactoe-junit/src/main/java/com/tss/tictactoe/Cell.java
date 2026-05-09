package com.tss.tictactoe;

public class Cell {

    private char symbol = ' ';
    private final int position;

    public Cell(int position) {
        this.position = position;
    }

    public boolean isEmpty() {
        return symbol == ' ';
    }

    public void setSymbol(char symbol) {
        this.symbol = symbol;
    }

    public char getSymbol() {
        return symbol;
    }

    public char getDisplay() {
        return isEmpty()
                ? Character.forDigit(position, 10)
                : symbol;
    }
}