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
            String user_name = (String) session.getAttribute("user_name");
            String user_email = (String) session.getAttribute("user_email");
            String user_id = (String) session.getAttribute("user_id");
            if(user_name!=null && user_email!="admin"){
                Connection con = dbConnect.getConnection();
                String queryCart = "SELECT * FROM cart_item WHERE user_id=?";
                String queryProduct = "SELECT * FROM product WHERE id=?";
                
                PreparedStatement psCart = con.prepareStatement(queryCart);
                PreparedStatement psProduct = con.prepareStatement(queryProduct);
                
                psCart.setString(1, user_id);
                ResultSet rsCart = psCart.executeQuery();
                
                int grand_total=0;
                %>
                <center>
                    <h1>Cart</h1>
                <br>
                <table>
                    <tr>
                        <th>Item</th>
                        <th>Price(per item)</th>
                        <th>Count</th>
                        <th>Total price</th>
                    </tr>
                <%
                    while(rsCart.next()){
                        String product_id = rsCart.getString("product_id");
                        int product_count = Integer.parseInt(rsCart.getString("count"));
                        
                        psProduct.setString(1, product_id);
                        ResultSet rsProduct = psProduct.executeQuery();
                        rsProduct.next();
                        int product_price = Integer.parseInt(rsProduct.getString("price"));
                        %>
                        <tr>
                            <td><%=rsProduct.getString("name")%></td>
                            <td>Rs.<%=product_price%></td>
                            <td><%=product_count%></td>
                            <td>Rs.<%=(product_count*product_price)%></td>
                        </tr>
                        <%
                        grand_total += product_count*product_price;
                    }
                %>
                </table>
                <br>
                <h4>Grand Total: Rs.<%=grand_total%></h4>
                <h3>Proceed to <a href="checkout.jsp">Checkout</a></h3>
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
