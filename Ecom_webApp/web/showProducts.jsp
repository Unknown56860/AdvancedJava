<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <%!
            public void addToCart(String prod_id, String user_id){
                Connection con = dbConnect.getConnection();
                String queryAddCartItem = "INSERT INTO cart_item(user_id, product_id, count) values(?, ?, ?)";
                try{
                    PreparedStatement psAddCartItem = con.prepareStatement(queryAddCartItem);
                    psAddCartItem.setString(1, user_id);
                    psAddCartItem.setString(2, prod_id);
                    psAddCartItem.setString(3, 1+"");
                }catch(Exception e){
                    System.out.println("Error: " + e);
                }
            }
        %>
        
        <%
        Connection con = dbConnect.getConnection();
        String queryGetProducts = "SELECT * FROM product";
        if(request.getParameter("category_id")!=null){
            queryGetProducts = "SELECT * FROM product where category_id="+
            request.getParameter("category_id");
        }
        PreparedStatement psProducts = con.prepareStatement(queryGetProducts);
        ResultSet rsProducts = psProducts.executeQuery();
        %>
        <table>
            <tr>
                <th>Name</th>
                <th>Price</th>
                <th>Description</th>
                <th></th>
            </tr>
        <%
        while(rsProducts.next()){
        %>
            <tr>
                <td><%=rsProducts.getString("name")%></td>
                <td>Rs.<%=rsProducts.getString("price")%></td>
                <td><%=rsProducts.getString("description")%></td>
                <td>
                    <form action="addToCart.jsp" method="post">
                        <input type="hidden" value="<%=rsProducts.getString("id")%>" name="product_id">
                        <input type="submit" value="Add to cart">
                    </form>
                </td>
            </tr>
        <%
        }
        %>
        </table>
    </body>
</html>
