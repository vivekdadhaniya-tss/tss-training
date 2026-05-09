package com.tss.springcore.service;

import com.tss.springcore.model.Computer;
import org.springframework.stereotype.Service;

@Service
public class ComputerServiceImpl implements IComputerService{

    private final Computer computer;

    public ComputerServiceImpl(Computer computer){
        this.computer = computer;
    }

    @Override
    public Computer getComputer() {
        return computer;
    }
}
