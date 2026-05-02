package com.servlet.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import com.servlet.Entity.Employee;
import com.servlet.utility.JDBCConnection;

public class EmployeeDao {

	Connection con=JDBCConnection.getConnection();
	
	
	public String saveEmployee(Employee employee)
	{
		try
		{
			PreparedStatement pst=con.prepareStatement("insert into employee values(?,?,?,?,?,?)");
			
			pst.setString(1,employee.getId());
			pst.setString(2,employee.getName());
			pst.setString(3,employee.getDep());
			pst.setString(4,employee.getSalary());
			pst.setString(5,employee.getGender());
			pst.setString(6,employee.getAddress());
			
			pst.execute();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return "Employee Register Successfully";
	}
	
	public boolean loginEmployee(String id,String name)
	{
		try
		{
			PreparedStatement pst=con.prepareStatement("select id, name from employee where id=? and name=?");
			
			pst.setString(1,id);// these data is coming from fronted and in this
			pst.setString(2,name);  // query only check the data is matching or not
			
			ResultSet rs=pst.executeQuery();
			
			if(rs.next())
			{
				return true;
			}
			else
			{
				return false;
			}
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return false;
	}
	
	public ResultSet loginEmployee1(String id , String name)
	{
		ResultSet rs=null;
		try
		{
			PreparedStatement pst=con.prepareStatement("select * from employee where id=? and name=?");
			pst.setString(1, id);
			pst.setString(2, name);
			
		     rs=pst.executeQuery();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rs;
		
	}
	
	
	public ArrayList<Employee> getAllEmployee()
	{
		ArrayList<Employee> employees=new ArrayList<Employee>();
		try
		{
			Statement st=con.createStatement();
			
			ResultSet rs=st.executeQuery("select * from employee");
			
			while(rs.next())
			{
				String id=rs.getString("id");
				String name=rs.getString("name");
				String dep=rs.getString("dep");
				String salary=rs.getString("salary");
				String gender=rs.getString("gender");
				String address=rs.getString("address");
				
				Employee employee=new Employee(id,name,dep,salary,gender,address);
				employees.add(employee);
			}
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return employees;
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
