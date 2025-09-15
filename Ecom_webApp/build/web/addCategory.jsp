<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Category</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <%
            String user_name = (String) session.getAttribute("user_name");
            String user_email = (String) session.getAttribute("user_email");
            if(user_name!=null && user_email=="admin"){
                Connection con = dbConnect.getConnection();
                String queryAddCategory = "INSERT INTO category(name) VALUES(?)";
                PreparedStatement psCategory = con.prepareStatement(queryAddCategory);
                psCategory.setString(1, request.getParameter("category_name"));
                int x = psCategory.executeUpdate();
                if(x>0){
                    %>
                    <center>
                        <h3>Category <%=request.getParameter("category_name")%> added successfully!</h3>
                        <h4>Back to <a href="admin.jsp">Admin</a></h4>
                    </center>
                    <%
                }else{
                    %>
                    <center>
                        <h3>Error, category may not have been added!</h3>
                        <h4>Back to <a href="admin.jsp">Admin</a></h4>
                    </center>
                    <%
                }
            }else if(user_name!=null && user_email!="admin"){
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
        <%@include file="footer.jsp" %>
    </body>
</html>
