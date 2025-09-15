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

public class AdminLoginServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AdminLoginServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminLoginServlet at " + request.getContextPath() + "</h1>");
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
        String admin_name = request.getParameter("adminName");
        String password = request.getParameter("adminPassword");
        try{
            Connection con = dbConnect.getConnection();
            String query = "SELECT * FROM admin WHERE name=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, admin_name);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                if(rs.getString("password").equals(password)){
                    HttpSession session = request.getSession();
                    
                    session.setAttribute("user_id", rs.getString("id"));
                    session.setAttribute("user_name", rs.getString("name"));
                    session.setAttribute("user_email", "admin");
                    session.setAttribute("user_mobile", "9999999999");
                    
                    session.setMaxInactiveInterval(30*60);
                    response.sendRedirect("admin.jsp");
                }else{
                    request.setAttribute("error", "Wrong password!");
                    request.getRequestDispatcher("adminLogin.jsp").forward(request, response);
                }
            }else{
                request.setAttribute("error", "Invalid admin name!");
                request.getRequestDispatcher("adminLogin.jsp").forward(request, response);
            }
        }catch(Exception e){
            System.out.println("Error: " + e);
            request.setAttribute("error", "Internal error, please try again!");
            request.getRequestDispatcher("adminLogin.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Admin authentication";
    }

}
