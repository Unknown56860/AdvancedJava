<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="static/css/style.css"/>
</head>
<body>
<nav>
    <p id="logo"><a href="index.jsp">E-Com Site</a></p>
    <ul>
        <li><a href="categories.jsp">Categories</a></li>
        <li><a href="index.jsp">Home</a></li>
        <%
            String user_name_nav = (String) session.getAttribute("user_name");
            String user_email_nav = (String) session.getAttribute("user_email");
            if(user_name_nav != null){
        %>
            <%-- Show cart link only for non-admin users --%>
            <% if(!"admin".equals(user_email_nav)){ %>
                <li><a href="cart.jsp">
                    <img src="static/res/cart.svg" width="30" height="30" alt="Cart"/>
                </a></li>
            <% } %>
            <li><span>Welcome, <%=user_name_nav%></span></li>
            <%-- Logout button --%>
            <li><a href="logout"><button>Logout</button></a></li>
        <%
            } else {
        %>
            <li><a href="userRegistration.jsp"><button>Sign Up</button></a></li>
            <li><a href="userLogin.jsp"><button>Login</button></a></li>
        <%
            }
        %>
    </ul>
</nav>
</body>
</html>
