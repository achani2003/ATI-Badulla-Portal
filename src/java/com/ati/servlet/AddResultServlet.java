package com.ati.servlet;

import com.ati.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddResultServlet")
public class AddResultServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String studentName =
                request.getParameter("student_name");

        String regNo =
                request.getParameter("reg_no");

        String course =
                request.getParameter("course");

        String gpa =
                request.getParameter("gpa");

        try{

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO results(student_name,reg_no,course,gpa) VALUES(?,?,?,?)"
            );

            ps.setString(1,studentName);
            ps.setString(2,regNo);
            ps.setString(3,course);
            ps.setString(4,gpa);

            ps.executeUpdate();

            response.sendRedirect("admin/manageResults.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}