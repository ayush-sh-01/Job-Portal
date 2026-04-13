package servelet_work;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@MultipartConfig
@WebServlet("/upload")
public class UploadSevelet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UploadSevelet() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		

		Part pt = request.getPart("img");
		String path = "C:\\Users\\LENOVO\\project-1-job-portal\\Job portal\\src\\main\\webapp\\folder\\";
		String fileName = pt.getSubmittedFileName();
		
		pt.write(path + File.separator + fileName);
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/emp_data");
			
			PreparedStatement pst = con.prepareStatement("insert into imagedata(name) value(?)");
			pst.setString(1, fileName);
			
			int i = pst.executeUpdate();
			
			if( i != 0) {
				
				response.sendRedirect("show.jsp");
			}
			else {
				response.getWriter().println("something went wrong");
			}
				
			
		} catch(ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
	}

	}


