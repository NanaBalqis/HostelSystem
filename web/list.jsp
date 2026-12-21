<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>List Users</title>
    </head>
    <body>
        <%@ page language="java" import="java.sql.*" %>
        <h1>Users List</h1>
        <table>
            <tr>
                <td>
                    <jsp:include page="index.html" />
                </td>
                <td>
                    <%
                        try {
                        //Establish a connection to MySql database
                        String driver = "com.mysql.jdbc.Driver";
                        String dbCon = System.getenv("HOSTEL_DB_URL");
                        Class.forName(driver);
                        String usr = System.getenv("HOSTEL_DB_USER"), pass=System.getenv("HOSTEL_DB_PASSWORD");
                        Connection conn = DriverManager.getConnection(dbCon, usr, pass);
                    %>
                    <%
                        //Create the statement
                        Statement stmt = conn.createStatement();
                        // Use the statement to Select the User attributes
                        // FROM the User Table
                        ResultSet rs = stmt.executeQuery(
                        "SELECT * FROM USER");
                    %>
                    <table border="1">
                        <tr>
                            <th>USER ID</th>
                            <th>USERNAME</th>
                            <th>PASSWORD</th>
                            <th>USER TYPE</th>
                        </tr>
                        <%
                        // Iterate over the ResultSet
                        while (rs.next()) { %>
                            <tr>
                                <td><%= rs.getInt("USER_ID")%></td>
                                <td><%= rs.getString("USERNAME")%></td>
                                <td><%= rs.getString("PASSWORD")%></td>
                                <td><%= rs.getString("USER_TYPE")%></td>
                            </tr>
                        <% } %>
                    </table>
                    <%
                        // Close the ResultSet
                        rs.close();
                        // Close the Statement
                        stmt.close();
                        // Close the Connection
                        conn.close();
                        } catch (SQLException sqle) {
                            out.println(sqle.getMessage());
                        } catch (Exception e) {
                            out.println(e.getMessage());
                        }
                    %>
                </td>
            </tr>
        </table>
    </body>
</html>
