package servelet_work;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java_work.Employee;
import java_work.EmployeeDao;
import java.io.IOException;
import java.util.List;

@WebServlet("/candidates")
public class CandidateServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        EmployeeDao dao = new EmployeeDao();

        // Filter parameter URL se aayega: /candidates?dept=Marketing
        String deptFilter = request.getParameter("dept");

        List<Employee> employees;

        // Agar filter select kiya hai to filtered list, warna sab
        if (deptFilter != null && !deptFilter.trim().isEmpty()) {
            employees = dao.getEmployeesByDept(deptFilter);
        } else {
            employees = dao.getAllEmployees();
        }

        int count = employees.size(); // DB hit nahi, list se hi count lo

        request.setAttribute("employees", employees);
        request.setAttribute("count", count);
        request.setAttribute("selectedDept", deptFilter); // filter dropdown ke liye

        request.getRequestDispatcher("/candidates.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name     = request.getParameter("name");
        String email    = request.getParameter("email");
        String phone    = request.getParameter("phone");
        String role     = request.getParameter("role");
        String deptName = request.getParameter("department");

        Employee e = new Employee(name, email, phone, role, deptName);

        EmployeeDao dao = new EmployeeDao();
        dao.addEmployee(e);

        response.sendRedirect(request.getContextPath() + "/candidates");
    }
}