package com.servlet.service;

import java.sql.ResultSet;
import java.util.ArrayList;

import com.servlet.Entity.Employee;
import com.servlet.dao.EmployeeDao;

public class EmployeeService {

	EmployeeDao dao=new EmployeeDao();
	
	public String saveEmployee(Employee employee)
	{
		return dao.saveEmployee(employee);
	}
	
	public boolean loginEmployee(String id,String name)
	{
		return dao.loginEmployee(id, name);
	}
	
	public ResultSet loginEmployee1(String id, String name)
	{
		return dao.loginEmployee1(id, name);
	}
	
	public ArrayList<Employee> getAllEmployee()
	{
		return dao.getAllEmployee();
	}
}
