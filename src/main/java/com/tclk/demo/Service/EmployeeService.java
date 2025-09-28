package com.tclk.demo.Service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.tclk.demo.Entity.Employee;
import com.tclk.demo.Repository.EmployeeRepository;

@Service
public class EmployeeService {

	private final EmployeeRepository repo;

	public EmployeeService(EmployeeRepository repository) {
		this.repo = repository;
	}

	public Employee save(Employee employee) {
		return repo.save(employee);
	}

	public List<Employee> findAll() {
		return repo.findAll();
	}

	public Employee findById(Long id) {
		return repo.findById(id).get();
	}

	public Employee update(Long id, Employee employee) {
		return repo.findById(id).map(existing -> {
			employee.setId(id);
			return repo.save(employee);
		}).orElseThrow(() -> new RuntimeException("Employee not found"));
	}

	public void delete(Long id) {
		repo.deleteById(id);
	}

}
