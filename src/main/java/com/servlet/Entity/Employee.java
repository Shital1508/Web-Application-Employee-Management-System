package com.servlet.Entity;

public class Employee {

	private String id;
	
	private String name;
	
	private String dep;
	
	private String salary;
	
	private String gender;
	
	private String address;

	
	public Employee(String id, String name, String dep, String salary, String gender, String address) {
		super();
		this.id = id;
		this.name = name;
		this.dep = dep;
		this.salary = salary;
		this.gender = gender;
		this.address = address;
	}


	public String getId() {
		return id;
	}


	public void setId(String id) {
		this.id = id;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getDep() {
		return dep;
	}


	public void setDep(String dep) {
		this.dep = dep;
	}


	public String getSalary() {
		return salary;
	}


	public void setSalary(String salary) {
		this.salary = salary;
	}


	public String getGender() {
		return gender;
	}


	public void setGender(String gender) {
		this.gender = gender;
	}


	public String getAddress() {
		return address;
	}


	public void setAddress(String address) {
		this.address = address;
	}
	
	
	
	
	
	
}
