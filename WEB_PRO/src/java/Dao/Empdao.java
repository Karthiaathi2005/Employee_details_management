package Dao;

import util.dbcon;
import java.sql.*;
import java.util.*;

public class Empdao {

    public boolean checkLogin(String userid, String password) {

        boolean status = false;

        try {
            Connection cn = dbcon.getConnection();

            PreparedStatement ps = cn.prepareStatement(
                "SELECT 1 FROM login WHERE TRIM(user_id) = ? AND TRIM(password) = ?"
            );

            ps.setString(1, userid.trim());
            ps.setString(2, password.trim());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
  public boolean signup(String userid, String fn, String ln, String email,
                      String pn, String hd, String jid, String sal,
                      String gen, String pass) {

    boolean status = false;
    Connection cn = null;

    try {
        cn = dbcon.getConnection();
        cn.setAutoCommit(false); 

        PreparedStatement check = cn.prepareStatement(
            "SELECT 1 FROM login WHERE USER_ID = ?"
        );
        check.setString(1, userid);
        ResultSet rs = check.executeQuery();

        if (rs.next()) {
           
            return false;
        }

        PreparedStatement p = cn.prepareStatement(
            "INSERT INTO emp_det VALUES (?,?,?,?,?,?,?,?,?)"
        );
        p.setString(1, userid);
        p.setString(2, fn);
        p.setString(3, ln);
        p.setString(4, email);
        p.setString(5, pn);
        p.setString(6, hd);
        p.setString(7, jid);
        p.setString(8, sal);
        p.setString(9, gen);

        p.executeUpdate();

        // 3️⃣ INSERT INTO login
        PreparedStatement p1 = cn.prepareStatement(
            "INSERT INTO login (USER_ID, \"PASSWORD\") VALUES (?,?)"
        );
        p1.setString(1, userid);
        p1.setString(2, pass);

        p1.executeUpdate();

        cn.commit(); // ✅ SUCCESS
        status = true;

    } catch (Exception e) {
        try {
            if (cn != null) cn.rollback(); // 🔥 ROLLBACK
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        e.printStackTrace(); // ✅ NOW YOU CAN SEE ERRORS
    }

    return status;
}public boolean add(String userid, String fn, String ln, String email,
                   String pn, String hd, String jid, String sal,
                   String gen, String pass) {

    boolean status = false;
    Connection cn = null;

    try {
        cn = dbcon.getConnection();
        cn.setAutoCommit(false);

        // Check if user exists
        PreparedStatement check = cn.prepareStatement(
            "SELECT 1 FROM login WHERE USER_ID = ?"
        );
        check.setString(1, userid);
        ResultSet rs = check.executeQuery();

        if (rs.next()) {
            System.out.println("User ID already exists: " + userid);
            return false;
        }

        // Insert into emp_det table
        PreparedStatement p = cn.prepareStatement(
            "INSERT INTO emp_det (EMP_ID,FIRST_NAME,LAST_NAME,EMAIL_ID,PNO,HIRE_DATE,JOB_ID,SALARY,GENDER) VALUES (?,?,?,?,?,?,?,?,?)"
        );
        p.setString(1, userid);
        p.setString(2, fn);
        p.setString(3, ln);
        p.setString(4, email);

        // Phone: PNO is NUMBER(20), convert string to long if not empty
        if (pn == null || pn.trim().isEmpty()) {
            p.setNull(5, java.sql.Types.NUMERIC);
        } else {
            try {
                p.setLong(5, Long.parseLong(pn));
            } catch (NumberFormatException e) {
                p.setNull(5, java.sql.Types.NUMERIC);
            }
        }

        p.setString(6, hd); // HIRE_DATE as string
        p.setString(7, jid);
        p.setString(8, sal); // SALARY as string
        p.setString(9, gen);

        p.executeUpdate();

        // Insert into login table
        PreparedStatement p1 = cn.prepareStatement(
            "INSERT INTO login (USER_ID, \"PASSWORD\") VALUES (?,?)"
        );
        p1.setString(1, userid);
        p1.setString(2, pass);
        p1.executeUpdate();

        cn.commit();
        status = true;
        System.out.println("Insert successful for user: " + userid);

    } catch (Exception e) {
        try {
            if (cn != null) cn.rollback();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        e.printStackTrace();
    }

    return status;
}
public String[] find(String empid) {

    String[] emp = new String[9];

    try {
        Connection cn = dbcon.getConnection();
        PreparedStatement ps =
            cn.prepareStatement("SELECT * FROM emp_det WHERE EMP_ID=?");
        ps.setString(1, empid);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            for(int i=0;i<9;i++)
                emp[i] = rs.getString(i+1);
        } else emp = null;

    } catch (Exception e) {
        e.printStackTrace();
        emp = null;
    }
    return emp;
}
public boolean edit(String userid, String fn, String ln, String email,
                    String pn, String hd, String jid, String sal,
                    String gen) {

    boolean status = false;

    try {
        Connection cn = dbcon.getConnection();

        PreparedStatement ps = cn.prepareStatement(
            "UPDATE emp_det SET FIRST_NAME=?, LAST_NAME=?, EMAIL_ID=?, PNO=?, " +
            "HIRE_DATE=?, JOB_ID=?, SALARY=?, GENDER=? WHERE EMP_ID=?"
        );

        ps.setString(1, fn);
        ps.setString(2, ln);
        ps.setString(3, email);
        ps.setString(4, pn);
        ps.setString(5, hd);
        ps.setString(6, jid);
        ps.setString(7, sal);
        ps.setString(8, gen);
        ps.setString(9, userid);

        status = ps.executeUpdate() > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return status;
}
public boolean delete(String userid) {

    boolean status = false;
    Connection cn = dbcon.getConnection();

    try {
        cn = dbcon.getConnection();
        cn.setAutoCommit(false); // IMPORTANT
        
        PreparedStatement p=cn.prepareStatement("delete from login where user_id=?");
        p.setString (1,userid);
        int row=p.executeUpdate();
        if(row>0){
            cn.commit();
        }

        PreparedStatement ps = cn.prepareStatement(
            "DELETE FROM emp_det WHERE TRIM(EMP_ID)=?"
        );
        ps.setString(1, userid.trim());

        int rows = ps.executeUpdate();

        if (rows > 0) {
            cn.commit();      // 🔥 THIS WAS MISSING
            status = true;
        } else {
            cn.rollback();
        }

    } catch (Exception e) {
        
        e.printStackTrace();
    }

    return status;
}
public List<String[]> displayAll() {

    List<String[]> list = new ArrayList<>();

    try {
        Connection cn = dbcon.getConnection();
        PreparedStatement ps = cn.prepareStatement(
    "SELECT * FROM emp_det ORDER BY TO_NUMBER(emp_id)"
);


        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            String[] e = new String[9];
            for (int i = 0; i < 9; i++) {
                e[i] = rs.getString(i + 1);
            }
            list.add(e);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}





    
    
    
}
