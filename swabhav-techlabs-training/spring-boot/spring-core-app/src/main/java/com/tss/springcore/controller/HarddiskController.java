package com.tss.springcore.controller;

import com.tss.springcore.model.Computer;
import com.tss.springcore.model.Harddisk;
import com.tss.springcore.service.IComputerService;
import com.tss.springcore.service.IHarddiskService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/app")
public class HarddiskController {

    private final IHarddiskService  harddiskService;

    public HarddiskController(IHarddiskService  harddiskService) {
        this.harddiskService = harddiskService;
    }

    @GetMapping("/harddisks")
    public Harddisk getHarddisk() {
        return harddiskService.getHarddisk();
    }
}
