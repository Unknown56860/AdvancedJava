<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
            <h1>User login</h1>
            <form action="login" method="post">
                <br><label>Email:</label>
                <input type="email" placeholder="john@hotmail.com" name="email" required>
                <br><label>Password:</label>
                <input type="password" placeholder="********" name="password" required>
                <br>
                <input type="submit" value="Login">
            </form>
            <br>
            <%
                String error = (String) request.getAttribute("error");
                if(error!=null){
                    %>
                        <h4><%=error%></h4>
                    <%
                }
            %>
        </center>
        
        <%@include file="footer.jsp" %>
    </body>
</html>
