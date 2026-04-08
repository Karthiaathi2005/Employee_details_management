package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class dbcon {
    private static Connection connection = null;

    public static Connection getConnection() {
        try {
            if (connection == null || connection.isClosed()) {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                connection = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE", 
                    "system", "system");
            }
            System.out.println("connected");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return connection;
    }
}
