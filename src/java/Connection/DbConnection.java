package Connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DbConnection {
    private Connection con;

    public DbConnection() {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection(
                    getConfig("DB_URL", "jdbc:mysql://localhost:3306/food_wastage"),
                    getConfig("DB_USER", "root"),
                    getRequiredConfig("DB_PASSWORD"));
        } catch (Exception e) {
            System.out.println("Error in DataBaseConstructor: " + e);
        }
    }

    private static String getConfig(String name, String defaultValue) {
        String systemValue = System.getProperty(name);
        if (systemValue != null && !systemValue.trim().isEmpty()) {
            return systemValue;
        }

        String environmentValue = System.getenv(name);
        if (environmentValue != null && !environmentValue.trim().isEmpty()) {
            return environmentValue;
        }

        return defaultValue;
    }

    private static String getRequiredConfig(String name) throws SQLException {
        String value = getConfig(name, null);
        if (value == null || value.trim().isEmpty()) {
            throw new SQLException("Missing required database setting: " + name);
        }
        return value;
    }

    public static Connection openConnection() throws SQLException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC driver is unavailable", e);
        }
        return DriverManager.getConnection(
                getConfig("DB_URL", "jdbc:mysql://localhost:3306/food_wastage"),
                getConfig("DB_USER", "root"),
                getRequiredConfig("DB_PASSWORD"));
    }

    // Return the actual Connection object
    public Connection getConnection() {
        return con;
    }

    public int Insert(String query) {
        int i = 0;
        try {
            Statement st = con.createStatement();
            i = st.executeUpdate(query);
            st.close();
        } catch (Exception ex) {
            System.out.println("Error Insert: " + ex);
        }
        return i;
    }

    public int Update(String query) {
        int i = 0;
        try {
            PreparedStatement pst = con.prepareStatement(query);
            i = pst.executeUpdate();
            pst.close();
        } catch (Exception ex) {
            System.out.println("Error Update: " + ex);
        }
        return i;
    }

    public ResultSet Select(String query) {
        ResultSet rs = null;
        try {
            Statement st = con.createStatement();
            rs = st.executeQuery(query);
        } catch (Exception ex) {
            System.out.println("Error Select: " + ex);
        }
        return rs;
    }

    public void close() {
        try {
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
