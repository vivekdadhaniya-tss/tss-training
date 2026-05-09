package com.tss.springcore.service;

import com.tss.springcore.model.Harddisk;
import org.springframework.stereotype.Service;

@Service
public class HarddiskServiceImpl implements IHarddiskService{

    private final Harddisk harddisk;

    public  HarddiskServiceImpl(Harddisk harddisk){
        this.harddisk = harddisk;
    }
    @Override
    public Harddisk getHarddisk() {
        return harddisk;
    }
}
