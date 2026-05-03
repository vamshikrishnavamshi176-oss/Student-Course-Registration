package com.gqt;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class SaveRecord extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Taking all data from the user (Frontend)
        int sid = Integer.parseInt(request.getParameter("sid"));
        String name = request.getParameter("fn");
        String gender = request.getParameter("gender");
        String city = request.getParameter("city");
        String course = request.getParameter("course");
        Float amount = Float.parseFloat(request.getParameter("amount"));

        // Sending data to the Entity class (Student)
        Student s = new Student();
        s.setSid(sid);
        s.setName(name);
        s.setGender(gender);
        s.setCity(city);
        s.setCourse(course);
        s.setAmount(amount);

        // Saving Student object into table using Hibernate
        SessionFactory sf = new Configuration().configure().buildSessionFactory();
        Session session = sf.openSession();
        session.beginTransaction();
        session.save(s);
        session.getTransaction().commit();
        session.close();

        // Loading save.jsp
        response.sendRedirect("Save.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
