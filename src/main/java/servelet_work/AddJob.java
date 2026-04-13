package servelet_work;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java_work.job;
import java_work.jobdao;
import java.io.IOException;

@WebServlet("/AddJob")
public class AddJob extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddJob() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title        = request.getParameter("title");
        String location     = request.getParameter("location");
        String jobType      = request.getParameter("jobType");
        String status       = request.getParameter("status");
      
        job j = new job();
        j.setTitle(title);
        j.setLocation(location);
        j.setJobType(jobType);
        j.setStatus(status);
        

        jobdao dao = new jobdao();
        boolean success = dao.addJob(j);

        if (success) {
        	response.sendRedirect("ShowJobs"); 
        } else {
            response.getWriter().println("Something went wrong!");
        }
    }
}