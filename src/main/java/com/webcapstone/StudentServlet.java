package com.webcapstone;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

import java.io.IOException;
import java.util.List;

public class StudentServlet extends HttpServlet {

    private SessionFactory factory;

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            factory = new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();

            System.out.println("✅ [StudentServlet] Hibernate SessionFactory ready");
        } catch (Exception e) {
            System.err.println("❌ [StudentServlet] Hibernate init failed: " + e.getMessage());
            throw new ServletException("Hibernate init failed", e);
        }
    }

    @Override
    public void destroy() {
        if (factory != null && !factory.isClosed()) {
            factory.close();
            System.out.println("✅ [StudentServlet] SessionFactory closed");
        }
        super.destroy();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {


        request.setCharacterEncoding("UTF-8");
        String name       = request.getParameter("name");
        String department = request.getParameter("department");
        String course     = request.getParameter("course");

        // ── Basic validation ───────────────────────────────────
        if (name == null || name.isBlank()) {
            response.sendRedirect(request.getContextPath()
                    + "/index.jsp?error=Name+is+required");
            return;
        }

        // ── Save via Hibernate ─────────────────────────────────
        Session     session = factory.openSession();
        Transaction tx      = session.beginTransaction();

        try {
            PriyaStudent student = new PriyaStudent(name, department, course);
            session.persist(student);
            tx.commit();
            System.out.println("✅ Saved: " + name + " | " + department);
        } catch (Exception e) {
            tx.rollback();
            System.err.println("❌ Save failed: " + e.getMessage());
        } finally {
            session.close();
        }

        response.sendRedirect(request.getContextPath()
                + "/index.jsp?saved=true");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // ── Check if this is a delete request ─────────────────
        String deleteId = request.getParameter("delete");
        if (deleteId != null) {
            deleteStudent(Integer.parseInt(deleteId));
            response.sendRedirect(request.getContextPath() + "/students");
            return;
        }

        // ── Fetch all students from H2 via Hibernate ───────────
        Session session = factory.openSession();
        List<PriyaStudent> students;

        try {
            Query<PriyaStudent> query = session.createQuery(
                    "from PriyaStudent s order by s.id", PriyaStudent.class);
            students = query.list();
        } finally {
            session.close();
        }

        request.setAttribute("students", students);


        request.getRequestDispatcher("/students.jsp")
                .forward(request, response);
    }

    // ── Helper: delete student by ID ──────────────────────────
    private void deleteStudent(int id) {
        Session     session = factory.openSession();
        Transaction tx      = session.beginTransaction();
        try {
            PriyaStudent s = session.get(PriyaStudent.class, id);
            if (s != null) {
                session.remove(s);
                tx.commit();
                System.out.println("✅ Deleted student ID: " + id);
            } else {
                tx.rollback();
            }
        } catch (Exception e) {
            tx.rollback();
            System.err.println("❌ Delete failed: " + e.getMessage());
        } finally {
            session.close();
        }
    }
}
