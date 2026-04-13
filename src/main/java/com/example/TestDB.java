package com.example;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;

public class TestDB {
    public static void main(String[] args) {
        try {
            Connection conn = DriverManager.getConnection("jdbc:h2:file:./data/employeedb;AUTO_SERVER=TRUE", "sa", "");
            ResultSet rs = conn.getMetaData().getColumns(null, null, "USERS", null);
            System.out.println("\n--- Columns in USERS table ---");
            boolean hasRows = false;
            while (rs.next()) {
                hasRows = true;
                System.out.println("- " + rs.getString("COLUMN_NAME") + " (" + rs.getString("TYPE_NAME") + ")");
            }
            if (!hasRows) {
                System.out.println("NO COLUMNS FOUND (Table might not exist!)");
            }
            System.out.println("------------------------------\n");
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
