package com.tss.tictactoe;

class DummyStrategy implements MoveStrategy {
    @Override
    public int getMove(Board board) {
        return 1;
    }
}