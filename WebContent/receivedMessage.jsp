<%@ page language="java" contentType="text/html; charset=UTF-8" %>
    <%@ page import="java.net.URLEncoder" %>
        <% String message=(String) request.getAttribute("message"); if (message==null) message="" ; String
            encoded=URLEncoder.encode(message, "UTF-8" ); %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="utf-8" />
                <title>Received Message - SecureVault</title>
                <link rel="stylesheet" href="css/style.css" />
            </head>

            <body>
                <div class="container">
                    <h2>📨 Received Message</h2>
                    <p class="muted">This is the message you sent:</p>
                    <textarea readonly><%= message %></textarea>
                    <div class="row" style="margin-top:12px;">
                        <a class="btn primary" href="desWorking.jsp?msg=<%= encoded %>">Message Encryption Decryption
                            using DES Algorithm Working</a>
                        <a class="link" href="sendMessage.jsp">Send another message</a>
                    </div>
                    <a href="index.html" class="link">Home</a>
                </div>
            </body>

            </html>