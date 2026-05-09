package com.tss;

public class Main {
    public static void main(String[] args) {
        BankService service = new BankService();

        System.out.println("---- Successful Transfer ----");
        service.transferMoney(2, 1, 2000);

        System.out.println("\n---- Failed Transfer ----");
        service.transferMoney(2, 1, 2000);
    }
}
