package com.techlabs.employeeapp.service;

import com.techlabs.employeeapp.dto.EmployeeApiResponse;
import com.techlabs.employeeapp.dto.EmployeeDto;


public interface EmployeeService {

    public EmployeeDto getEmployee(Long employeeId);

    public EmployeeApiResponse getEmployeeWithDepartment(Long employeeId);
}
