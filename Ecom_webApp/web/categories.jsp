<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <%
            String user_email = (String) session.getAttribute("user_email");
            Connection con = dbConnect.getConnection();
            String queryGetCategories = "SELECT * FROM category";
            PreparedStatement psCategories = con.prepareStatement(queryGetCategories);
            ResultSet rsCategories = psCategories.executeQuery();
        %>
        <center>
            <h1>Filter products by category</h1>
        <form action="index.jsp" method="post">
            <%
                while(rsCategories.next()){
            %>
            <label><%=rsCategories.getString("name")%></label>
            <input type="radio" value="<%=rsCategories.getString("id")%>" name="category_id">
            <br>
            <%
                }
            %>
            <input type="submit" value="Filter">
        </form>
        </center>
        <%@include file="footer.jsp" %>
    </body>
</html>
