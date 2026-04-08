package Servlet;

import Dao.Empdao;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.*;

@WebServlet(name = "emp", urlPatterns = {"/emp"})
public class empservlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        Empdao dao = new Empdao();

        if ("add".equals(action)) {

            boolean status = dao.add(
                request.getParameter("userid"),
                request.getParameter("fname"),
                request.getParameter("lname"),
                request.getParameter("email"),
                request.getParameter("phone"),
                request.getParameter("hiredate"),
                request.getParameter("jobid"),
                request.getParameter("salary"),
                request.getParameter("gender"),
                request.getParameter("password")
            );

            request.setAttribute("msg",
                status ? "Employee added successfully"
                       : "User already exists");
             List<String[]> list = dao.displayAll();

    request.setAttribute("emplist", list);

    // do NOT clear form values here
    request.getRequestDispatcher("emp.jsp").forward(request, response);

            request.getRequestDispatcher("emp.jsp").forward(request, response);

        } else if ("find".equals(action)) {

            String[] emp = dao.find(request.getParameter("userid"));

            if (emp != null) {
                request.setAttribute("userid", emp[0]);
                request.setAttribute("fname", emp[1]);
                request.setAttribute("lname", emp[2]);
                request.setAttribute("email", emp[3]);
                request.setAttribute("phone", emp[4]);
                request.setAttribute("hiredate", emp[5]); // keep yyyy-MM-dd

                //String hd = emp[5]; // value from DB
//
//if (hd != null && hd.contains("-")) {
//    String[] d = hd.split("-");
//    if (d[0].length() == 4) { 
//        // dd-MM-yyyy → yyyy-MM-dd
//        hd = d[0] + "-" + d[1] + "-" + d[2];
//    }
//}



                request.setAttribute("jobid", emp[6]);
                request.setAttribute("salary", emp[7]);
                request.setAttribute("gender", emp[8]);
                 List<String[]> list = dao.displayAll();

    request.setAttribute("emplist", list);

    
                
            } else {
                request.setAttribute("msg", "Employee not found");
            }

            request.getRequestDispatcher("emp.jsp").forward(request, response);
        }
        else if ("edit".equals(action)) {

    boolean status = dao.edit(
        request.getParameter("userid"),
        request.getParameter("fname"),
        request.getParameter("lname"),
        request.getParameter("email"),
        request.getParameter("phone"),
        request.getParameter("hiredate"),
        request.getParameter("jobid"),
        request.getParameter("salary"),
        request.getParameter("gender")
    );

    request.setAttribute("msg",
        status ? "Employee updated successfully"
               : "Employee not found");
     List<String[]> list = dao.displayAll();

    request.setAttribute("emplist", list);

    // do NOT clear form values here
    

    request.getRequestDispatcher("emp.jsp").forward(request, response);
}

else if ("delete".equals(action)) {

    boolean status = dao.delete(request.getParameter("userid"));

    if (status) {
        request.setAttribute("msg", "Employee deleted successfully");

        // clear form
        request.setAttribute("userid", "");
        request.setAttribute("fname", "");
        request.setAttribute("lname", "");
        request.setAttribute("email", "");
        request.setAttribute("phone", "");
        request.setAttribute("hiredate", "");
        request.setAttribute("jobid", "");
        request.setAttribute("salary", "");
        request.setAttribute("gender", "");
         List<String[]> list = dao.displayAll();

    request.setAttribute("emplist", list);

    // do NOT clear form values here
    request.getRequestDispatcher("emp.jsp").forward(request, response);

    } else {
        request.setAttribute("msg", "Employee not found");
    }

    request.getRequestDispatcher("emp.jsp").forward(request, response);
}
   else if ("display".equals(action)) {

    List<String[]> list = dao.displayAll();

    request.setAttribute("emplist", list);

    // do NOT clear form values here
    request.getRequestDispatcher("emp.jsp").forward(request, response);
}




    }
}
