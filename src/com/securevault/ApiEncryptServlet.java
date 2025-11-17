package com.securevault;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/api/encrypt")
public class ApiEncryptServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private String escapeJson(String s) {
        if (s == null)
            return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String message = req.getParameter("message");
        String key = req.getParameter("key"); // optional
        resp.setContentType("application/json;charset=UTF-8");
        try (PrintWriter out = resp.getWriter()) {
            try {
                String encrypted;
                if (key != null && key.trim().length() > 0) {
                    encrypted = CryptoUtil.encrypt(message, key.trim());
                } else {
                    encrypted = CryptoUtil.encrypt(message);
                }
                out.print("{\"result\":\"" + escapeJson(encrypted) + "\"}");
            } catch (Exception e) {
                out.print("{\"error\":\"" + escapeJson(e.getMessage()) + "\"}");
            }
        }
    }
}
