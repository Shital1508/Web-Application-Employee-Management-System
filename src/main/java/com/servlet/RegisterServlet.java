package com.servlet;

import java.io.IOException;

import com.servlet.Entity.Employee;
import com.servlet.service.EmployeeService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/do-registration")
public class RegisterServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String id= req.getParameter("id");
		String name=req.getParameter("name");
		String dep=req.getParameter("dep");
		String salary=req.getParameter("salary");
		String gender=req.getParameter("gender");
		String address=req.getParameter("address");	

		Employee employee=new Employee(id,name,dep,salary,gender,address);
		
		EmployeeService service=new EmployeeService();
		
		String msg=service.saveEmployee(employee);
		
		req.setAttribute("msg", msg);
		req.getRequestDispatcher("register.jsp").include(req, resp);
		
		
		
	}
	
}
