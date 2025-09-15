<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <%
            String name = (String) session.getAttribute("user_name");
            String email = (String) session.getAttribute("user_email");
            if(name!=null && email=="admin"){
                %>
                <center>
                    <h1>Hello <%=name%></h1>
                    <h4>
                        <a href="index.jsp">View site</a>
                    </h4>
                </center>
                <h4>
                    <a href="manageUser.jsp">Manage users</a>
                </h4>
                <h4>
                    <a href="manageProducts.jsp">Manage products</a>
                </h4>
                <br>
                <form action="addCategory.jsp" method="post">
                    <label>Category name</label>
                    <input type="text" name="category_name" required><br>
                    <input type="submit" value="Add product Category">
                </form>
                <%
            }else if(name!=null && email!="admin"){
                %>
                <h1>You are not admin!</h1>
                <h4>Go to <a href="adminLogin.jsp">Admin login</a></h4>
                <%
            }else{
                %>
                <h1>Login with an admin account first!</h1>
                <h4>Go to <a href="adminLogin.jsp">Admin login</a></h4>
                <%
            }
        %>
        <%@include file="footer.jsp" %>
    </body>
</html>
