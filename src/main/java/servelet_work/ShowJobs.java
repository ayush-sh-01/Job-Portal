package servelet_work;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java_work.job;
import java_work.jobdao;
import java.io.IOException;
import java.util.List;

@WebServlet("/ShowJobs")
public class ShowJobs extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ShowJobs() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. fetch all jobs from DB
        jobdao dao = new jobdao();
        List<job> jobs = dao.getAllJobs();

        // 2. send to JSP
        request.setAttribute("jobs", jobs);

        // 3. forward to jobs.jsp
        request.getRequestDispatcher("jobs.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }
}