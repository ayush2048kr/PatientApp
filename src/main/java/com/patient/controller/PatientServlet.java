package com.patient.controller;

import com.patient.dao.PatientDAO;
import com.patient.model.Patient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/patients")
public class PatientServlet extends HttpServlet {

    private final PatientDAO dao = new PatientDAO();

    // ── Security filter: redirect to login if not authenticated ──────────────
    private boolean checkSession(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return false;
        }
        return true;
    }

    // ── GET: list / search / show form ───────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!checkSession(req, res)) return;

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
                req.getRequestDispatcher("/add-patient.jsp").forward(req, res);
                break;

            case "edit":
                int editId = Integer.parseInt(req.getParameter("id"));
                Patient p  = dao.getPatientById(editId);
                req.setAttribute("patient", p);
                req.getRequestDispatcher("/edit-patient.jsp").forward(req, res);
                break;

            case "delete":
                int delId = Integer.parseInt(req.getParameter("id"));
                dao.deletePatient(delId);
                req.getSession().setAttribute("msg", "Patient deleted successfully.");
                res.sendRedirect(req.getContextPath() + "/patients");
                break;

            case "search":
                String keyword     = req.getParameter("keyword");
                List<Patient> results = dao.searchPatients(keyword);
                req.setAttribute("patients", results);
                req.setAttribute("keyword",  keyword);
                req.getRequestDispatcher("/dashboard.jsp").forward(req, res);
                break;

            default: // "list"
                List<Patient> all = dao.getAllPatients();
                req.setAttribute("patients", all);
                req.getRequestDispatcher("/dashboard.jsp").forward(req, res);
        }
    }

    // ── POST: insert / update ─────────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!checkSession(req, res)) return;

        String action = req.getParameter("action");

        Patient p = new Patient();
        p.setName     (req.getParameter("name"));
        p.setAge      (Integer.parseInt(req.getParameter("age")));
        p.setGender   (req.getParameter("gender"));
        p.setDisease  (req.getParameter("disease"));
        p.setDoctor   (req.getParameter("doctor"));
        p.setAdmitDate(req.getParameter("admit_date"));
        p.setContact  (req.getParameter("contact"));

        if ("add".equals(action)) {
            dao.addPatient(p);
            req.getSession().setAttribute("msg", "Patient added successfully!");
        } else if ("edit".equals(action)) {
            p.setId(Integer.parseInt(req.getParameter("id")));
            dao.updatePatient(p);
            req.getSession().setAttribute("msg", "Patient updated successfully!");
        }

        res.sendRedirect(req.getContextPath() + "/patients");
    }
}
