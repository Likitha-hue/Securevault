<%@ page language="java" contentType="text/html; charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="utf-8" />
        <title>Send Message - SecureVault</title>
        <link rel="stylesheet" href="css/style.css" />
    </head>

    <body>
        <div class="container">
            <h2>✉️ Send Message</h2>
            <p class="muted">Type the message you want to send. Click <strong>Send Message</strong>.</p>
            <form action="sendMessage" method="post">
                <textarea name="message" placeholder="Type your message here..." required></textarea>
                <div class="row" style="margin-top:12px;">
                    <button type="submit" class="btn primary">Send Message</button>
                    <a class="link" href="index.html" style="margin-left:16px;">Cancel</a>
                </div>
            </form>
        </div>
    </body>

    </html>