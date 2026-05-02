package com.servlet;

import java.io.IOException;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.servlet.Entity.Employee;
import com.servlet.service.EmployeeService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/do-login")
public class LoginServlet extends HttpServlet{

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		

		String id=req.getParameter("id");
		String name=req.getParameter("name");
		
		EmployeeService service=new EmployeeService();
		
		boolean result=service.loginEmployee(id, name);
		
//		if(result==true)
//		{
//			rs.getString(name)
//			req.setAttribute("msg", "Login Successful");
//			req.getRequestDispatcher("profile.jsp").forward(req, resp);
//		}
//		else
//		{
//			req.setAttribute("msg", "Invalid ID or Name");
//			req.getRequestDispatcher("login.jsp").include(req,resp);
//		}
		
		ResultSet rs=service.loginEmployee1(id, name);
		
		try
		{
			if(rs.next())
			{
				String id1=rs.getString("id");
				String name1=rs.getString("name");
				String dep=rs.getString("dep");
				String salary=rs.getString("salary");
				String gender=rs.getString("gender");
				String address=rs.getString("address");
				
				Employee employee =new Employee(id1,name1,dep,salary,gender,address);
				req.setAttribute("employee", employee);
				req.getRequestDispatcher("profile.jsp").forward(req, resp);
			}
			else
			{
				req.setAttribute("msg", "Invalid id and name");
				req.getRequestDispatcher("login.jsp").include(req, resp);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
