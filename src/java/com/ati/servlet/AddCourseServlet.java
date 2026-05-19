package com.ati.servlet;

import com.ati.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddCourseServlet")
public class AddCourseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String course = request.getParameter("course_name");
        String duration = request.getParameter("duration");
        String description = request.getParameter("description");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO courses(course_name,duration,description) VALUES(?,?,?)"
            );

            ps.setString(1, course);
            ps.setString(2, duration);
            ps.setString(3, description);

            ps.executeUpdate();

            response.sendRedirect("admin/manageCourses.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}