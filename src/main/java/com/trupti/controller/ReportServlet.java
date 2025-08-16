package com.trupti.controller;


import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
		private static final long serialVersionUID = 1L;

		protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

			response.setContentType("text/html");
			PrintWriter out = response.getWriter();

			String username = request.getParameter("username");
			String area = request.getParameter("area");
			String description = request.getParameter("description");
			String category = request.getParameter("category");

			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				Connection con = DriverManager.getConnection(
					"jdbc:mysql://localhost:3306/safetydb", "root", "Trupti@123");

				PreparedStatement ps = con.prepareStatement(
					"INSERT INTO reports(username, area, description, category, report_time) VALUES (?, ?, ?, ?, NOW())");

				ps.setString(1, username);
				ps.setString(2, area);
				ps.setString(3, description);
				ps.setString(4, category);

				int result = ps.executeUpdate();

				if (result > 0) {
					out.println("<h2>Report Submitted Successfully!</h2>");
					out.println("<a href='index.jsp'>Back to Home</a>");
				} else {
					out.println("<h2>Submission Failed.</h2>");
				}

				con.close();
			} catch (Exception e) {
				e.printStackTrace();
				out.println("<h2>Error: " + e.getMessage() + "</h2>");
			}
		}
	}
