package com.lab.data;

import com.lab.enums.ResourceType;
import com.lab.factory.ResourceFactory;
import com.lab.model.Resource;
import java.lang.reflect.Field;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DataHelper {

    public <T> List<T> getList(String procedure, Class<T> type, Object... params) {
        List<T> list = new ArrayList<>();

        try (Connection connection = DbConnection.open();
             PreparedStatement command = createCommand(connection, procedure, params);
             ResultSet rows = command.executeQuery()) {

            while (rows.next()) {
                T item = createItem(rows, type);
                fillItem(item, rows);
                list.add(item);
            }
        } catch (Exception e) {
            throw new RuntimeException("Error in procedure " + procedure, e);
        }

        return list;
    }

    public <T> T getOne(String procedure, Class<T> type, Object... params) {
        List<T> list = getList(procedure, type, params);
        if (list.isEmpty()) {
            return null;
        }
        return list.get(0);
    }

    public Result execute(String procedure, Object... params) {
        return getOne(procedure, Result.class, params);
    }

    private PreparedStatement createCommand(Connection connection, String procedure, Object[] params) throws SQLException {
        String sql = "EXEC dbo." + procedure;
        for (int i = 0; i < params.length; i += 2) {
            if (i > 0) {
                sql += ",";
            }
            sql += " @" + params[i] + " = ?";
        }

        PreparedStatement command = connection.prepareStatement(sql);
        int number = 1;
        for (int i = 1; i < params.length; i += 2) {
            command.setObject(number, params[i]);
            number++;
        }
        return command;
    }

    private <T> T createItem(ResultSet rows, Class<T> type) throws Exception {
        if (type == Resource.class) {
            ResourceType resourceType = ResourceType.fromId(rows.getInt("TypeId"));
            Resource resource = ResourceFactory.getFactory(resourceType).createResource();
            return type.cast(resource);
        }
        return type.getDeclaredConstructor().newInstance();
    }

    private void fillItem(Object item, ResultSet rows) throws Exception {
        ResultSetMetaData columns = rows.getMetaData();
        for (int i = 1; i <= columns.getColumnCount(); i++) {
            Field field = findField(item.getClass(), columns.getColumnLabel(i));
            if (field != null) {
                field.setAccessible(true);
                field.set(item, readValue(rows, i, field.getType()));
            }
        }
    }

    private Field findField(Class<?> type, String columnName) {
        while (type != null) {
            for (Field field : type.getDeclaredFields()) {
                if (field.getName().equalsIgnoreCase(columnName)) {
                    return field;
                }
            }
            type = type.getSuperclass();
        }
        return null;
    }

    private Object readValue(ResultSet rows, int column, Class<?> type) throws SQLException {
        if (type == int.class) return rows.getInt(column);
        if (type == double.class) return rows.getDouble(column);
        if (type == boolean.class) return rows.getBoolean(column);
        return rows.getObject(column, type);
    }
}
