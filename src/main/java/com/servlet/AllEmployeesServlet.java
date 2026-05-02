package com.servlet;

import java.io.IOException;
import java.util.ArrayList;

import com.servlet.Entity.Employee;
import com.servlet.service.EmployeeService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/all-employees")
public class AllEmployeesServlet extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		
		EmployeeService service=new EmployeeService();
		
		ArrayList<Employee> employees=service.getAllEmployee();
		
		req.setAttribute("employees", employees);
		
		req.getRequestDispatcher("all-employees.jsp").forward(req, resp);
		
	}
	

}
