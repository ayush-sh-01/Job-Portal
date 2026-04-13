package servelet_work;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java_work.Employee;
import java_work.EmployeeDao;

import java.io.IOException;

@WebServlet("/AddCandidate")
public class AddCandidate extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public AddCandidate() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		
		String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("position");
        String departmentName = request.getParameter("department");
        
        Employee e = new Employee(name, email, phone, role, departmentName);
        
        
        EmployeeDao dao = new EmployeeDao();
        int i = dao.addEmployee(e);
        
        if (i != 0) {
            response.sendRedirect("layout.jsp");   
        } else {
            response.getWriter().println(request.getContextPath() + "/candidates");
        }
	}

}
