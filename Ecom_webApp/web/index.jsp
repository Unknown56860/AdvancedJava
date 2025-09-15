<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
            <h1>
            <%
                String user_name = (String) session.getAttribute("user_name");
                if(user_name!=null){
                    %>Welcome to the store, <%=user_name%><%
                }
                else{
                    %>Welcome to the online shopping store!<%
                }
            %>
            </h1>
            <%@include file="showProducts.jsp" %>
        </center>
        <%@include file="footer.jsp" %>
    </body>
</html>
