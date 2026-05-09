package com.tss.tictactoe;

import java.util.Scanner;

public class HumanMoveStrategy implements MoveStrategy {

    private final Scanner scanner;

    public HumanMoveStrategy(Scanner scanner) {
        this.scanner = scanner;
    }

    @Override
    public int getMove(Board board) {

        while (true) {
            try {
                int max = board.getMaxPosition();
                System.out.print("Enter position (1-" + max + "): ");
                return scanner.nextInt();
            } catch (Exception e) {
                System.out.println("Invalid input! Enter number only.");
                scanner.nextLine();
            }
        }
    }
}