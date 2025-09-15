<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.dbConnect" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Product</title>
    </head>
    <body>
        <%@include file="nav.jsp" %>
        <center>
        <%
            String name = (String) session.getAttribute("user_name");
            String email = (String) session.getAttribute("user_email");
            
            String product_id = request.getParameter("id");
            String task = request.getParameter("alter");
            
            if(name!=null && email=="admin"){
                Connection con = dbConnect.getConnection();
                if(request.getParameter("product_id")!=null){
                    String queryAlterProduct = "UPDATE product SET name=?, price=?, description=?, category_id=? WHERE id=?";
                    PreparedStatement psAlterProduct = con.prepareStatement(queryAlterProduct);
                    psAlterProduct.setString(1, request.getParameter("name"));
                    psAlterProduct.setString(2, request.getParameter("price"));
                    psAlterProduct.setString(3, request.getParameter("description"));
                    psAlterProduct.setString(4, request.getParameter("category_id"));
                    psAlterProduct.setString(5, request.getParameter("product_id"));
                    
                    int x = psAlterProduct.executeUpdate();
                    if(x>0){
                        %>
                        <h3>Product successfully updated!</h3>
                        <h4><a href="manageProducts.jsp">Go back!</a></h4>
                        <%
                    }else{
                        %>
                        <h3>Some error occurred!</h3>
                        <h4><a href="manageProducts.jsp">Go back!</a></h4>
                        <%
                    }
                }else if(product_id!=null && task!=null){
                    if(task.equals("Modify")){
                        String queryGetCategories = "SELECT * FROM category";
                        PreparedStatement psCategories = con.prepareStatement(queryGetCategories);
                        ResultSet rsCategories = psCategories.executeQuery();
                        
                        String queryGetProductInfo = "SELECT * FROM product WHERE id=?";
                        PreparedStatement psProductInfo = con.prepareStatement(queryGetProductInfo);
                        psProductInfo.setString(1, product_id);
                        ResultSet rsProductInfo = psProductInfo.executeQuery();
                        if(rsProductInfo.next()){
                            %>
                            <h1>Product modification</h1>
                            <br>
                            <form action="modifyProduct.jsp" method="post">
                                <input type="hidden" value="<%=product_id%>" name="product_id">
                                <label>Name: </label>
                                <input type="text" placeholder="<%=rsProductInfo.getString("name")%>" name="name" required><br>
                                <label>Price: </label>
                                <input type="text" placeholder="<%=rsProductInfo.getString("price")%>" name="price" required><br>
                                <label>Description: </label>
                                <textarea name="description" placeholder="<%=rsProductInfo.getString("description")%>" required></textarea><br>
                                <label>Category: </label>
                                <select name="category_id">
                                    <%
                                    while(rsCategories.next()){
                                    %>
                                    <option value="<%=rsCategories.getString("id")%>" 
                                            <%
                                            if(rsCategories.getString("id").equals(rsProductInfo.getString("category_id"))){
                                                %>selected<%
                                            }
                                            %>
                                            >
                                        <%=rsCategories.getString("name")%>
                                    </option>
                                    <%
                                    }
                                    %>
                                </select><br>
                                <input type="submit" value="Update product">
                            </form>
                            <%
                        }else{
                            %>
                            <h3>There was some error!</h3>
                            <h4><a href="manageProducts.jsp">Go back!</a></h4>
                            <%
                        }
                    }else if(task.equals("Delete")){
                        String query = "DELETE FROM product WHERE id=?";
                        PreparedStatement ps = con.prepareStatement(query);
                        ps.setString(1, product_id);
                        int x = ps.executeUpdate();
                        if(x>0){
                            %>
                            <h3>Product successfully deleted!</h3>
                            <h4><a href="manageProducts.jsp">Go back!</a></h4>
                            <%
                        }else{
                            %>
                            <h3>There was some error!</h3>
                            <h4><a href="manageProducts.jsp">Go back!</a></h4>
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
