package com.tss;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BankService {

    public void transferMoney(int fromId, int toId, int amount) {

        Connection conn = null;

        try {

            conn = DBConnection.connect();
            conn.setAutoCommit(false); // Start transaction

            // Step 1: Check balance
//            String checkBalance = "SELECT balance FROM accounts WHERE id = ?";
//            PreparedStatement checkStmt = conn.prepareStatement(checkBalance);
//            checkStmt.setInt(1, fromId);
//
//            ResultSet rs = checkStmt.executeQuery();
//
//            int balance = 0;
//
//            if (rs.next()) {
//                balance = rs.getInt("balance");
//            }

//            if (balance < amount) {
//                System.out.println("Transfer Failed: Insufficient Balance");
//                conn.rollback();
//                return;
//            }

            // Step 2: Debit
            String debitSQL = "UPDATE accounts SET balance = balance - ? WHERE id = ?";
            PreparedStatement debitStmt = conn.prepareStatement(debitSQL);
            debitStmt.setInt(1, amount);
            debitStmt.setInt(2, fromId);
            debitStmt.executeUpdate();

            // Step 3: Credit
            String creditSQL = "UPDATE accounts SET balance = balance + ? WHERE id = ?";
            PreparedStatement creditStmt = conn.prepareStatement(creditSQL);
            creditStmt.setInt(1, amount);
            creditStmt.setInt(2, toId);
            creditStmt.executeUpdate();

            // Step 4: Commit
            conn.commit();

            System.out.println("Transfer Successful!");

        } catch (Exception e) {

            try {

                if (conn != null) {
                    conn.rollback();
                    System.out.println("Transaction Failed. Rolled Back!");
                }

            } catch (Exception ex) {
                System.out.println(ex.getMessage());
            }

        } finally {
            if(conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    throw new RuntimeException(e);
                }
            }
        }
    }
}