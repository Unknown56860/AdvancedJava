package auth;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.sql.*;
import db.dbConnect;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet Session</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Session at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        try{
            Connection con = dbConnect.getConnection();
            
            String login_query = "SELECT * FROM user WHERE email=?";
            PreparedStatement ps = con.prepareStatement(login_query);
            ps.setString(1, email);
            
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                if(rs.getString("password").equals(password)){
                    HttpSession session = request.getSession();
                    
                    session.setAttribute("user_id", rs.getString("id"));
                    session.setAttribute("user_name", rs.getString("name"));
                    session.setAttribute("user_email", rs.getString("email"));
                    session.setAttribute("user_mobile", rs.getString("mobile"));
                    
                    session.setMaxInactiveInterval(3*60*60); // 3 hours
                    response.sendRedirect("index.jsp");
                }
                else{
                    request.setAttribute("error", "Wrong password!");
                    request.getRequestDispatcher("userLogin.jsp").forward(request, response);
                }
            }
            else{
                request.setAttribute("error", "Email not registered!");
                request.getRequestDispatcher("userLogin.jsp").forward(request, response);
            }
        }
        catch(Exception e){
            System.out.println("Error: " + e);
            request.setAttribute("error", "Internal error, please try again!");
            request.getRequestDispatcher("userLogin.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Session serve servlet";
    }
}
