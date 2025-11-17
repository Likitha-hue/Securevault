package com.securevault;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/encrypt")
public class EncryptServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String message = request.getParameter("message");
        String key = request.getParameter("key"); // optional
        String encrypted;
        if (key != null && key.trim().length() > 0) {
            encrypted = CryptoUtil.encrypt(message, key.trim());
        } else {
            encrypted = CryptoUtil.encrypt(message);
        }

        // Save to file (optional)
        try (FileWriter fw = new FileWriter("encrypted.txt")) {
            fw.write(encrypted);
        } catch (Exception e) {
            // ignore file write errors for demo
        }

        request.setAttribute("result", encrypted);
        RequestDispatcher rd = request.getRequestDispatcher("encrypt.jsp");
        rd.forward(request, response);
    }
}
