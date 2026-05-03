package com.gqt;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class DeleteRecord extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Taking Student ID from the user (Frontend)
        int sid = Integer.parseInt(request.getParameter("sid"));

        // Opening Hibernate Session
        SessionFactory sf = new Configuration().configure().buildSessionFactory();
        Session session = sf.openSession();
        session.beginTransaction();

        // Fetching existing Student by ID
        Student s = session.get(Student.class, sid);

        if (s != null) {
            // Deleting the Student object
            session.delete(s);
            session.getTransaction().commit();
        } else {
            session.getTransaction().rollback();
        }

        session.close();

        // Loading Delete.jsp
        response.sendRedirect("Delete.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}