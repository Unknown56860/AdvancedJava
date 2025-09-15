<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Products</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
        <%
            String name = (String) session.getAttribute("user_name");
            String email = (String) session.getAttribute("user_email");
            if(name!=null && email=="admin"){
                Connection con = dbConnect.getConnection();
                
                if(request.getParameter("name")!=null){
                    String queryAddProduct = "INSERT INTO product(name, price, description, category_id) VALUES(?, ?, ?, ?)";
                    PreparedStatement psAddProduct = con.prepareStatement(queryAddProduct);
                    psAddProduct.setString(1, request.getParameter("name"));
                    psAddProduct.setString(2, request.getParameter("price"));
                    psAddProduct.setString(3, request.getParameter("description"));
                    psAddProduct.setString(4, request.getParameter("category_id"));
                    int x = psAddProduct.executeUpdate();
                    if(x>0){
                        %>
                        <h3>Product added successfully!</h3>
                        <%
                    }else{
                        %>
                        <h3>Some error occurred!</h3>
                        <%
                    }
                }
                String queryGetCategories = "SELECT * FROM category";
                PreparedStatement psCategories = con.prepareStatement(queryGetCategories);
                ResultSet rsCategories = psCategories.executeQuery();
                
                String queryGetProducts = "SELECT * FROM product";
                PreparedStatement productsPS = con.prepareStatement(queryGetProducts);
                ResultSet productsRS = productsPS.executeQuery();
                %>
                <h1>Products manager</h1>
                <br>
                <h3>Add new product</h3>
                <form action="manageProducts.jsp" method="post">
                    <label>Name: </label>
                    <input type="text" name="name" required><br>
                    <label>Price: </label>
                    <input type="text" name="price" required><br>
                    <label>Description: </label>
                    <textarea name="description" required></textarea><br>
                    <label>Category: </label>
                    <select name="category_id">
                        <%
                        while(rsCategories.next()){
                        %>
                        <option value="<%=rsCategories.getString("id")%>">
                            <%=rsCategories.getString("name")%>
                        </option>
                        <%
                        }
                        %>
                    </select><br>
                    <input type="submit" value="Add product">
                </form>
                <br>
                <h3>Current products:</h3>
                <table>
                    <tr>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Operations</th>
                    </tr>
                    <%
                    while(productsRS.next()){
                        %>
                        <tr>
                            <td><%=productsRS.getString("name")%></td>
                            <td><%=productsRS.getString("price")%></td>
                            <td>
                                <form action="modifyProduct.jsp" method="post">
                                    <input type="hidden" value="<%=productsRS.getString("id")%>" name="id">
                                    <input type="submit" value="Modify" name="alter">
                                    <input type="submit" value="Delete" name="alter">
                                </form>
                            </td>
                        </tr>
                        <%
                    }
                    %>
                    
                </table>
                <%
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
