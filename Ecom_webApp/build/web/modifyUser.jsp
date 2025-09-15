<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update user</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
        <%
            String name = (String) session.getAttribute("user_name");
            String email = (String) session.getAttribute("user_email");
            
            String user_id = request.getParameter("id");
            String task = request.getParameter("alter");
            
            if(name!=null && email=="admin"){
                Connection con = dbConnect.getConnection();
                if(request.getParameter("user_id")!=null){
                    String queryAlterUser = "UPDATE user SET name=?, email=?, password=?, mobile=? WHERE id=?";
                    PreparedStatement psAlterUser = con.prepareStatement(queryAlterUser);
                    psAlterUser.setString(1, request.getParameter("name"));
                    psAlterUser.setString(2, request.getParameter("email"));
                    psAlterUser.setString(3, request.getParameter("password"));
                    psAlterUser.setString(4, request.getParameter("mobile"));
                    psAlterUser.setString(5, request.getParameter("user_id"));
                    int x = psAlterUser.executeUpdate();
                    if(x>0){
                        %>
                        <h3>User successfully updated!</h3>
                        <h4><a href="manageUser.jsp">Go back!</a></h4>
                        <%
                    }else{
                        %>
                        <h3>Some error occurred!</h3>
                        <h4><a href="manageUser.jsp">Go back!</a></h4>
                        <%
                    }
                }else if(user_id!=null && task!=null){
                    if(task.equals("Modify")){
                        String queryGetUserInfo = "SELECT * FROM user WHERE id=?";
                        PreparedStatement psUserInfo = con.prepareStatement(queryGetUserInfo);
                        psUserInfo.setString(1, user_id);
                        ResultSet rsUserInfo = psUserInfo.executeQuery();
                        if(rsUserInfo.next()){
                            %>
                            <h1>User modification</h1>
                            <br>
                            <form action="modifyUser.jsp" method="post">
                                <input type="hidden" value="<%=user_id%>" name="user_id">
                                <label>Name: </label>
                                <input type="text" placeholder="<%=rsUserInfo.getString("name")%>" name="name" required><br>
                                <label>Email: </label>
                                <input type="text" placeholder="<%=rsUserInfo.getString("email")%>" name="email" required><br>
                                <label>Password: </label>
                                <input type="text" placeholder="<%=rsUserInfo.getString("password")%>" name="password" required><br>
                                <label>Mobile: </label>
                                <input type="tel" placeholder="<%=rsUserInfo.getString("mobile")%>" name="mobile" required><br>

                                <input type="submit" value="Update user">
                            </form>
                            <%
                        }else{
                            %>
                            <h3>There was some error!</h3>
                            <h4><a href="manageUser.jsp">Go back!</a></h4>
                            <%
                        }
                    }else if(task.equals("Delete")){
                        String query = "DELETE FROM user WHERE id=?";
                        PreparedStatement ps = con.prepareStatement(query);
                        ps.setString(1, user_id);
                        int x = ps.executeUpdate();
                        if(x>0){
                            %>
                            <h3>User successfully deleted!</h3>
                            <h4><a href="manageUser.jsp">Go back!</a></h4>
                            <%
                        }else{
                            %>
                            <h3>There was some error!</h3>
                            <h4><a href="manageUser.jsp">Go back!</a></h4>
                            <%
                        }
                    }
                }else{
                    %>
                    <h1>Invalid request!</h1>
                    <%
                }
                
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
