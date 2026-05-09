package com.techlabs.employeeapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Data
public class EmployeeApiResponse {
    private EmployeeDto employeeDto;
    private DepartmentDto departmentDto;
}