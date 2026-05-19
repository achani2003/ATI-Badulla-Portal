package com.ati.servlet;

import com.ati.db.DBConnection;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddGalleryServlet")
@MultipartConfig
public class AddGalleryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String description = request.getParameter("description");

        Part filePart = request.getPart("image");

        String fileName = Paths.get(
                filePart.getSubmittedFileName()
        ).getFileName().toString();

        String uploadPath = getServletContext()
                .getRealPath("") + File.separator
                + "uploads";

        File uploadDir = new File(uploadPath);

        if(!uploadDir.exists()){
            uploadDir.mkdir();
        }

        filePart.write(uploadPath + File.separator + fileName);

        String imagePath = "uploads/" + fileName;

        try{

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO gallery(title,description,image_path,upload_date) VALUES(?,?,?,?)"
            );

            ps.setString(1,title);
            ps.setString(2,description);
            ps.setString(3,imagePath);
            ps.setString(4,LocalDate.now().toString());

            ps.executeUpdate();

            response.sendRedirect("admin/manageGallery.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}