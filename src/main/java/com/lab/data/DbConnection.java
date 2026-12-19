package com.lab.data;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DbConnection {

    private static final String URL = readUrl();

    public static Connection open() throws SQLException {
        return DriverManager.getConnection(URL);
    }

    private static String readUrl() {
        try (InputStream file = DbConnection.class.getResourceAsStream("/db.properties")) {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            Properties settings = new Properties();
            settings.load(file);
            return settings.getProperty("db.url");
        } catch (IOException | ClassNotFoundException e) {
            throw new RuntimeException("Cannot read db.properties or load the SQL Server driver", e);
        }
    }
}
