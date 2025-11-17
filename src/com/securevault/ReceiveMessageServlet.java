package com.securevault;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/sendMessage")
public class ReceiveMessageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String message = req.getParameter("message");
        if (message == null)
            message = "";
        req.setAttribute("message", message);
        RequestDispatcher rd = req.getRequestDispatcher("receivedMessage.jsp");
        rd.forward(req, resp);
    }
}
