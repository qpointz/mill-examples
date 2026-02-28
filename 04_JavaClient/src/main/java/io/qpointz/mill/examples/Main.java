package io.qpointz.mill.examples;

import java.sql.*;
import java.util.List;

public class Main {
    public static void main(String[] args) throws SQLException {
        List.of(
                "select * from `skymill`.`cities` limit 5" ,
                "select count(*) as `BOOKINGS` from `skymill`.`bookings`" ,
                " SELECT\n" +
                        "          tp.`travel_class`,\n" +
                        "          COUNT(*) AS `tickets`,\n" +
                        "          SUM(tp.`total_price`) AS `revenue`,\n" +
                        "          AVG(tp.`total_price`) AS `avg_ticket_price`\n" +
                        "        FROM `skymill`.`ticket_prices` tp\n" +
                        "        GROUP BY tp.`travel_class`\n" +
                        "        ORDER BY `revenue` DESC"
        ).forEach(Main::runQuery);
    }

    private static void runQuery(String sql) {
        try (Connection con = DriverManager.getConnection("jdbc:mill:grpc://localhost:9090")) {
            PreparedStatement stmt = con.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();
            showResult(rs);
        } catch (SQLException exception) {
            throw new RuntimeException(exception);
        }
    }

    private static void showResult(ResultSet rs) throws SQLException {
        ResultSetMetaData meta = rs.getMetaData();
        int columns = meta.getColumnCount();
        List<String[]> rows = new java.util.ArrayList<>();

        String[] header = new String[columns];
        int[] widths = new int[columns];
        for (int i = 1; i <= columns; i++) {
            String name = meta.getColumnLabel(i);
            header[i - 1] = name;
            widths[i - 1] = name.length();
        }

        while (rs.next()) {
            String[] row = new String[columns];
            for (int i = 1; i <= columns; i++) {
                Object value = rs.getObject(i);
                String text = value == null ? "NULL" : value.toString();
                row[i - 1] = text;
                widths[i - 1] = Math.max(widths[i - 1], text.length());
            }
            rows.add(row);
        }

        printSeparator(widths);
        printRow(header, widths);
        printSeparator(widths);
        for (String[] row : rows) {
            printRow(row, widths);
        }
        printSeparator(widths);
    }

    private static void printSeparator(int[] widths) {
        StringBuilder sb = new StringBuilder("+");
        for (int width : widths) {
            sb.append("-".repeat(width + 2)).append("+");
        }
        System.out.println(sb);
    }

    private static void printRow(String[] cells, int[] widths) {
        StringBuilder sb = new StringBuilder("|");
        for (int i = 0; i < cells.length; i++) {
            sb.append(" ");
            sb.append(String.format("%-" + widths[i] + "s", cells[i]));
            sb.append(" |");
        }
        System.out.println(sb);
    }
}