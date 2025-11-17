package com.securevault;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/decrypt")
public class DecryptServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String encrypted = request.getParameter("encrypted");
        String key = request.getParameter("key"); // optional
        String decrypted;
        if (key != null && key.trim().length() > 0) {
            decrypted = CryptoUtil.decrypt(encrypted, key.trim());
        } else {
            decrypted = CryptoUtil.decrypt(encrypted);
        }

        request.setAttribute("result", decrypted);
        RequestDispatcher rd = request.getRequestDispatcher("decrypt.jsp");
        rd.forward(request, response);
    }
}
