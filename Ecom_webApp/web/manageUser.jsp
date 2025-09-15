<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage User</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
        <%
            String name = (String) session.getAttribute("user_name");
            String email = (String) session.getAttribute("user_email");
            if(name!=null && email=="admin"){
                Connection con = dbConnect.getConnection();
                String queryGetUser = "SELECT * FROM user";
                PreparedStatement userPS = con.prepareStatement(queryGetUser);
                ResultSet userRS = userPS.executeQuery();
                %>
                <h1>User manager</h1>
                <br>
                <h3>Add <a href="userRegistration.jsp">new user</a></h3>
                <br>
                <h3>Currently existing users:</h3>
                <table>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Mobile</th>
                        <th>Password</th>
                        <th>Operations</th>
                    </tr>
                    <%
                    while(userRS.next()){
                        %>
                        <tr>
                            <td><%=userRS.getString("name")%></td>
                            <td><%=userRS.getString("email")%></td>
                            <td><%=userRS.getString("mobile")%></td>
                            <td><%=userRS.getString("password")%></td>
                            <td>
                                <form action="modifyUser.jsp" method="post">
                                    <input type="hidden" value="<%=userRS.getString("id")%>" name="id">
                                    <input type="Submit" value="Modify" name="alter">
                                    <input type="Submit" value="Delete" name="alter">
                                </form>
                            </td>
                        </tr>
                        <%
                    }
                    %>
                    
                </table>
                <%
            }else if(name!=null && email!="admin"){
                %>
                <h3>Looks like you're on the wrong track!</h3>
                <h3>You might want to go <a href="index.jsp">here.</a></h3>
                <%
            }else{
                %>
                <h3>Looking for something?</h3>
                <h3>You can go <a href="index.jsp">here.</a></h3>
                <%
            }
        %>
        </center>
        <%@include file="footer.jsp" %>
    </body>
</html>
