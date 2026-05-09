package com.tss.tictactoe;

import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class BoardTest {

    private Board board;

    @BeforeAll
    static void setupOnce() {
        System.out.println("Starting Board Tests...");
    }

    @BeforeEach
    void setup() {
        board = new Board(3);
    }

    @Test
    @DisplayName("Board should allow valid move")
    void placeMoveValid() {
        assertTrue(board.placeMove(1, 'X'));
    }

    @Test
    @DisplayName("Board should not allow move on occupied cell")
    void placeMoveOnOccupiedCell() {
        board.placeMove(1, 'X');
        assertFalse(board.placeMove(1, 'O'));
    }

    @Test
    @DisplayName("Board should not allow out-of-range positions")
    void placeMoveOutOfRange() {
        assertFalse(board.placeMove(0, 'X'));
        assertFalse(board.placeMove(10, 'X'));
    }

    @Test
    @DisplayName("Row win should return WIN")
    void rowWinTest() {
        board.placeMove(1, 'X');
        board.placeMove(2, 'X');
        board.placeMove(3, 'X');

        assertEquals(GameState.WIN, board.evaluate('X'));
    }

    @Test
    @DisplayName("Column win should return WIN")
    void columnWinTest() {
        board.placeMove(1, 'O');
        board.placeMove(4, 'O');
        board.placeMove(7, 'O');

        assertEquals(GameState.WIN, board.evaluate('O'));
    }

    @Test
    @DisplayName("Diagonal win should return WIN")
    void diagonalWinTest() {
        board.placeMove(1, 'X');
        board.placeMove(5, 'X');
        board.placeMove(9, 'X');

        assertEquals(GameState.WIN, board.evaluate('X'));
    }

    @Test
    @DisplayName("Full board with no winner should return DRAW")
    void drawTest() {
        board.placeMove(1, 'X');
        board.placeMove(2, 'O');
        board.placeMove(3, 'X');
        board.placeMove(4, 'X');
        board.placeMove(5, 'O');
        board.placeMove(6, 'X');
        board.placeMove(7, 'O');
        board.placeMove(8, 'X');
        board.placeMove(9, 'O');

        assertEquals(GameState.DRAW, board.evaluate('X'));
    }
}