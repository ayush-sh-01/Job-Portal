package servelet_work;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java_work.jobdao;
import java.io.IOException;

@WebServlet("/DeleteJob")
public class DeleteJob extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteJob() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        jobdao dao = new jobdao();
        boolean success = dao.deleteJob(id);

        if (success) {
        	response.sendRedirect("ShowJobs");
        } else {
            response.getWriter().println("Something went wrong!");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }
}