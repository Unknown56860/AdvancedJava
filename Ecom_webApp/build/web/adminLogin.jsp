<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin login</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
            <h1>Admin login</h1>
            <%
                String error = (String) request.getAttribute("error");
                if(error!=null){
                    %>
                        <h4 style="color: red"><%=error%></h4>
                    <%
                }
            %>
            <form action="loginAdmin" method="post">
                <br><label>Name:</label>
                <input type="text" placeholder="adminX" name="adminName" required>
                <br><label>Password:</label>
                <input type="password" placeholder="********" name="adminPassword" required>
                <br>
                <input type="submit" value="Login">
            </form>
            
        </center>
        <%@include file="footer.jsp" %>
    </body>
</html>
