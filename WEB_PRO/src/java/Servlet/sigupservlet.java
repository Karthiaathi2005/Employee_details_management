/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import Dao.Empdao;
import javax.servlet.*;
@WebServlet(name = "sigupservlet", urlPatterns = {"/sigupservlet"})
public class sigupservlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        processRequest(req, res);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.sendRedirect("signup.jsp");
    }

    protected void processRequest(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String userid = req.getParameter("userid");
        String fn = req.getParameter("fname");
        String ln = req.getParameter("lname");
        String email = req.getParameter("email");
        String pn = req.getParameter("phone");
        String hd = req.getParameter("hiredate");
        String jid = req.getParameter("jobid");
        String sal = req.getParameter("salary");
        String gen = req.getParameter("gender");
        String pass = req.getParameter("password");

        Empdao d = new Empdao();
        boolean is = d.signup(userid, fn, ln, email, pn, hd, jid, sal, gen, pass);

        if (is) {
   req.setAttribute("success", "Signup successfully");
RequestDispatcher rd = req.getRequestDispatcher("signup.jsp");
rd.forward(req, res);

} else {
    req.setAttribute("error", "User already exists");
    RequestDispatcher rd = req.getRequestDispatcher("signup.jsp");
    rd.forward(req, res);
}

    }
}
