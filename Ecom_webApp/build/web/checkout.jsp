<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <%
            String user_name = (String) session.getAttribute("user_name");
            String user_email = (String) session.getAttribute("user_email");
            String user_id = (String) session.getAttribute("user_id");
            if(user_name!=null && user_email!="admin"){
                %>
                <center>
                    <h1>Checkout</h1>
                </center>
                <form action="#" method="post">
                    <label>Card number: </label>
                    <input type="number" name="card_number" required><br>
                    <label>Card Holder name: </label>
                    <input type="text" name="card_holder_name" required><br>
                    <label>Valid through: </label>
                    <input type="date" name="card_valadity" required><br>
                    <label>CVV: </label>
                    <input type="text" name="card_cvv" required><br>

                    <input type="submit" value="Proceed to pay">
                </form>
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
