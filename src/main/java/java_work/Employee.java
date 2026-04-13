package java_work;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Employee {
	private int id;
	private String name;
	private String email;
	private String phone;
	private String role;
	private String departmentName;
	public Employee(String name, String email, String phone, String role, String departmentName) {
		super();
		this.name = name;
		this.email = email;
		this.phone = phone;
		this.role = role;
		this.departmentName = departmentName;
	}

	
}