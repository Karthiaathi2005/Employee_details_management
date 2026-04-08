package Servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Dao.Empdao;


@WebServlet(name = "loginservlet", urlPatterns = {"/loginservlet"})

public class loginservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        RequestDispatcher rd = req.getRequestDispatcher("index.jsp");
        rd.forward(req, res);
    }
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {

    String user = req.getParameter("userid");
    String pass = req.getParameter("pass");

    Empdao dao = new Empdao();
    boolean isValid = dao.checkLogin(user, pass);

    if (isValid) {
        // ✅ SUCCESS
        res.sendRedirect(req.getContextPath() + "/emp.jsp");
    } else {
        // ❌ FAILED
        req.setAttribute("error", "Invalid User ID or Password");
        RequestDispatcher rd = req.getRequestDispatcher("index.jsp");
        rd.forward(req, res);
    }
}


}



