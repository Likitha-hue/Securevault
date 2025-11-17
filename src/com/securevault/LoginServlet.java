package com.securevault;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Simple demo validation (you can replace this with SQL validation later)
        if ("admin".equals(username) && "1234".equals(password)) {
            out.println("<html><body>");
            out.println("<h2>Login Successful!</h2>");
            out.println("<a href='encrypt.jsp'>Go to Encryption Page</a>");
            out.println("</body></html>");
        } else {
            out.println("<html><body>");
            out.println("<h2>Invalid Username or Password</h2>");
            out.println("<a href='index.html'>Try Again</a>");
            out.println("</body></html>");
        }

        out.close();
    }
}
