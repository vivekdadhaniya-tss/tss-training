package com.tss.tictactoe;

public class Board {

    private final int size;
    private final Cell[][] grid;

    public Board(int size) {
        this.size = size;
        this.grid = new Cell[size][size];

        int position = 1;
        for (int i = 0; i < size; i++)
            for (int j = 0; j < size; j++)
                grid[i][j] = new Cell(position++);
    }

    public boolean placeMove(int position, char symbol) {

        if (position < 1 || position > size * size)
            return false;

        int row = (position - 1) / size;
        int col = (position - 1) % size;

        if (!grid[row][col].isEmpty())
            return false;

        grid[row][col].setSymbol(symbol);
        return true;
    }

    public GameState evaluate(char symbol) {

        if (checkWin(symbol))
            return GameState.WIN;

        if (isFull())
            return GameState.DRAW;

        return GameState.IN_PROGRESS;
    }

    private boolean checkWin(char symbol) {

        for (int i = 0; i < size; i++) {

            boolean row = true, col = true;

            for (int j = 0; j < size && (row || col); j++) {
                if (grid[i][j].getSymbol() != symbol) row = false;
                if (grid[j][i].getSymbol() != symbol) col = false;
            }

            if (row || col) return true;
        }

        boolean diag1 = true, diag2 = true;

        for (int i = 0; i < size; i++) {
            if (grid[i][i].getSymbol() != symbol) diag1 = false;
            if (grid[i][size - i - 1].getSymbol() != symbol) diag2 = false;
        }

        return diag1 || diag2;
    }

    private boolean isFull() {
        for (Cell[] row : grid)
            for (Cell cell : row)
                if (cell.isEmpty())
                    return false;

        return true;
    }

    public int getMaxPosition() {
        return size * size;
    }

    public void print() {

        for (int i = 0; i < size; i++) {

            for (int j = 0; j < size; j++) {
                System.out.print(" " + grid[i][j].getDisplay() + " ");
                if (j < size - 1) System.out.print("|");
            }

            System.out.println();

            if (i < size - 1)
                System.out.println("-----------");
        }
    }
}