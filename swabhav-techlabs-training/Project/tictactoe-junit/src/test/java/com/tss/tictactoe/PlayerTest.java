package com.tss.tictactoe;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class PlayerTest {

    @Test
    void createPlayerTest() {
        Player player = new Player("Vivek", 'X', new DummyStrategy());

        assertEquals("Vivek", player.getName());
        assertEquals('X', player.getSymbol());
    }

    @Test
    void makeMoveShouldUseStrategy() {
        Player player = new Player("Test", 'X', new DummyStrategy());
        Board board = new Board(3);

        int move = player.makeMove(board);

        assertEquals(1, move);
    }
}