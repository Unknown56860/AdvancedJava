<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <%
            String user_name = (String) session.getAttribute("user_name");
            String user_email = (String) session.getAttribute("user_email");
            String user_id = (String) session.getAttribute("user_id");
            if(user_name!=null && user_email!="admin"){
                Connection con = dbConnect.getConnection();
                String queryCheckItem = "SELECT * FROM (SELECT * FROM cart_item WHERE user_id=?) as ci WHERE ci.product_id=?";
                PreparedStatement psCheckItem = con.prepareStatement(queryCheckItem);
                psCheckItem.setString(1, user_id);
                psCheckItem.setString(2, request.getParameter("product_id"));
                ResultSet rsCheckItem = psCheckItem.executeQuery();
                int x=0;
                if(rsCheckItem.next()){
                    String queryUpdateItem = "UPDATE cart_item SET count=count+1 WHERE id=?";
                    PreparedStatement psUpdateItem = con.prepareStatement(queryUpdateItem);
                    psUpdateItem.setString(1, rsCheckItem.getString("id"));
                    x = psUpdateItem.executeUpdate();
                }else{
                    String queryCreateItem = "INSERT INTO cart_item(user_id, product_id, count) VALUES(?, ?, ?)";
                    PreparedStatement psCreateItem = con.prepareStatement(queryCreateItem);
                    psCreateItem.setString(1, user_id);
                    psCreateItem.setString(2, request.getParameter("product_id"));
                    psCreateItem.setString(3, "1");
                    x = psCreateItem.executeUpdate();
                }
                if(x>0){
                    %>
                <center>
                    <h3>Item Successfully added to cart!</h3>
                    <%
                }else{
                    %>
                    <h3>Error adding the item!</h3>
                    <%
                }
                %>
                <h4>Back to <a href="index.jsp">Shopping</a></h4>
                <br>
                <h3>Proceed to <a href="cart.jsp">Cart</a> for checkout.</h3>
                </center>
                <%
            }else if(user_name!=null && user_email=="admin"){
                %>
                <center>
                    <h1>You need to be a user to have this feature.</h1>
                </center>
                <%
            }else{
                %>
                <center>
                    <h1>Please login first!</h1>
                </center>
                <%
            }
        %>
        <%@include file="footer.jsp" %>
    </body>
</html>
