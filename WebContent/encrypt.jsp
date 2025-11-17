<%@ page language="java" contentType="text/html; charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Encrypted Result</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <div class="container">
            <h2>🔐 Encrypted Text</h2>
            <textarea readonly><%= request.getAttribute("result") %></textarea><br>
            <div class="row">
                <a href="index.html" class="btn">Back</a>
                <a href="desWorking.jsp" class="btn primary">Open DES Working</a>
            </div>
        </div>
    </body>

    </html>