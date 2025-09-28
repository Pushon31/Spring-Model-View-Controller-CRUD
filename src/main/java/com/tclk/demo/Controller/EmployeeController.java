package com.tclk.demo.Controller;

import java.time.Instant;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tclk.demo.Entity.Employee;
import com.tclk.demo.Service.EmployeeService;

import lombok.RequiredArgsConstructor;

@Controller
@RequestMapping("/employees")
@RequiredArgsConstructor
public class EmployeeController {
	private final EmployeeService service;
	
	@GetMapping
	public String list(Model model) {
		model.addAttribute("employees",service.findAll());
		return "employee-list";
	}
	
	 @GetMapping("/new")
	    public String createForm(Model model) {
	        model.addAttribute("employee", new Employee());
	        return "employee-form";
	    }

	    @PostMapping
	    public String save(@ModelAttribute("employee") Employee emp,
	                       @RequestParam("dobStr") String dobStr) {
//	        emp.setDob(Instant.parse(dobStr + "T00:00:00Z")); // parsing from date input
	    	if (dobStr != null && !dobStr.isBlank()) {
	            emp.setDob(
	                java.time.LocalDate.parse(dobStr)
	                    .atStartOfDay(java.time.ZoneId.systemDefault())
	                    .toInstant()
	            );
	        }
	        service.save(emp);
	        return "redirect:/employees";
	    }

	    @GetMapping("/edit/{id}")
	    public String editForm(@PathVariable Long id, Model model) {
	    	System.out.println("id : " + id);
	        model.addAttribute("employee", service.findById(id));
	        return "employee-form";
	    }

	    @GetMapping("/delete/{id}")
	    public String delete(@PathVariable Long id) {
	        service.delete(id);
	        return "redirect:/employees";
	    }
}
