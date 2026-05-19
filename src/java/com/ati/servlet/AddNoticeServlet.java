package com.ati.servlet;

import com.ati.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddNoticeServlet")
public class AddNoticeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String date = request.getParameter("notice_date");
        String priority = request.getParameter("priority");

        try{

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO notices(title,content,notice_date,priority) VALUES(?,?,?,?)"
            );

            ps.setString(1,title);
            ps.setString(2,content);
            ps.setString(3,date);
            ps.setInt(4,Integer.parseInt(priority));

            ps.executeUpdate();

            response.sendRedirect("admin/manageNotices.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}