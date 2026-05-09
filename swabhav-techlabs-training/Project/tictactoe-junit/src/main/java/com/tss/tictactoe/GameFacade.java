package com.tss.tictactoe;

import java.util.Scanner;

public class GameFacade {

    private final Board board;
    private final Player player1;
    private final Player player2;
    private Player currentPlayer;
    private final Scanner scanner;

    public GameFacade() {

        scanner = new Scanner(System.in);

        board = new Board(3);
        player1 = new Player("Player X", 'X',
                new HumanMoveStrategy(scanner));

        player2 = new Player("Player O", 'O',
                new HumanMoveStrategy(scanner));

        currentPlayer = player1;
    }

    public void start() {

        while (true) {

            board.print();

            int move = currentPlayer.makeMove(board);

            if (!board.placeMove(move, currentPlayer.getSymbol())) {
                System.out.println("Invalid move! Try again.");
                continue;
            }

            GameState state = board.evaluate(currentPlayer.getSymbol());

            if (state == GameState.WIN) {
                board.print();
                System.out.println(currentPlayer.getName() + " wins!");
                break;
            }

            if (state == GameState.DRAW) {
                board.print();
                System.out.println("Game Draw!");
                break;
            }

            switchTurn();
        }
    }

    private void switchTurn() {
        currentPlayer = (currentPlayer == player1) ? player2 : player1;
    }
}