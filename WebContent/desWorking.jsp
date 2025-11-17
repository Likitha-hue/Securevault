<%@ page language="java" contentType="text/html; charset=UTF-8" %>
    <% String preMsg=request.getParameter("msg"); if (preMsg==null) preMsg="" ; String
        jsSafe=preMsg.replace("\\", "\\\\" ).replace("'", "\\'" ).replace("\"", "\\\"");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset=" utf-8" />
    <title>DES Working - SecureVault</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="css/style.css" />
    <style>
        /* small additions for key inputs */
        .key-input {
            width: 100%;
            padding: 8px;
            margin-top: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }

        .label {
            font-size: 0.9rem;
            color: #aaa;
            margin-top: 8px;
            display: block;
        }
    </style>
    </head>

    <body>
        <div class="work-wrapper">
            <header class="work-header">
                <h1>DES — Live Working</h1>
                <p class="muted">Left: Encryption — Right: Decryption</p>
            </header>

            <main class="work-grid">
                <section class="card">
                    <h3>🔐 Encryption</h3>
                    <textarea id="encryptInput" placeholder="Enter plain text to encrypt..."></textarea>

                    <label class="label">Enter Key (8 characters)</label>
                    <input id="encryptKey" class="key-input" maxlength="8"
                        placeholder="Type 8 char key (e.g. myKey123)">

                    <div class="row">
                        <button class="btn" onclick="useReceived()">Use received message</button>
                        <button class="btn primary" onclick="doEncrypt()">Encrypt</button>
                    </div>

                    <label class="muted">Encrypted result (Base64 DES):</label>
                    <textarea id="encryptOutput" readonly></textarea>
                </section>

                <section class="card">
                    <h3>🔓 Decryption</h3>
                    <textarea id="decryptInput" placeholder="Paste encrypted text to decrypt..."></textarea>

                    <label class="label">Enter Key (8 characters)</label>
                    <input id="decryptKey" class="key-input" maxlength="8"
                        placeholder="Enter key used during encryption">

                    <div class="row">
                        <button class="btn" onclick="pasteEncrypted()">Paste encrypted result</button>
                        <button class="btn primary" onclick="doDecrypt()">Decrypt</button>
                    </div>

                    <label class="muted">Decrypted result:</label>
                    <textarea id="decryptOutput" readonly></textarea>
                </section>
            </main>

            <footer class="work-footer">
                <a href="index.html" class="link">Back to Home</a>
                <a href="sendMessage.jsp" class="link">Send Message</a>
            </footer>
        </div>

        <script>
            const preloaded = '<%= jsSafe %>';

            function useReceived() {
                if (preloaded && preloaded.length > 0) {
                    document.getElementById('encryptInput').value = preloaded;
                } else {
                    alert('No received message preloaded.');
                }
            }

            function doEncrypt() {
                const msg = document.getElementById('encryptInput').value.trim();
                const key = document.getElementById('encryptKey').value.trim();
                if (!msg) { alert('Enter message to encrypt'); return; }
                if (!key || key.length !== 8) { if (!confirm('Key not 8 chars — proceed using default key?')) return; }

                fetch('api/encrypt', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: new URLSearchParams({ message: msg, key: key })
                })
                    .then(res => res.json())
                    .then(data => {
                        if (data.error) { alert('Error: ' + data.error); return; }
                        document.getElementById('encryptOutput').value = data.result;
                        document.getElementById('decryptInput').value = data.result;
                    })
                    .catch(() => {
                        // fallback: submit to existing EncryptServlet by opening a form (include 'key')
                        const form = document.createElement('form');
                        form.method = 'post';
                        form.action = 'encrypt';
                        const ta = document.createElement('textarea');
                        ta.name = 'message';
                        ta.value = msg;
                        form.appendChild(ta);
                        const ki = document.createElement('input');
                        ki.type = 'hidden';
                        ki.name = 'key';
                        ki.value = key;
                        form.appendChild(ki);
                        document.body.appendChild(form);
                        form.submit();
                    });
            }

            function doDecrypt() {
                const enc = document.getElementById('decryptInput').value.trim();
                const key = document.getElementById('decryptKey').value.trim();
                if (!enc) { alert('Paste encrypted text to decrypt'); return; }
                if (!key || key.length !== 8) { if (!confirm('Key not 8 chars — proceed using default key?')) return; }

                fetch('api/decrypt', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: new URLSearchParams({ encrypted: enc, key: key })
                })
                    .then(res => res.json())
                    .then(data => {
                        if (data.error) { alert('Error: ' + data.error); return; }
                        document.getElementById('decryptOutput').value = data.result;
                    })
                    .catch(() => {
                        // fallback: submit to DecryptServlet with key
                        const form = document.createElement('form');
                        form.method = 'post';
                        form.action = 'decrypt';
                        const ta = document.createElement('textarea');
                        ta.name = 'encrypted';
                        ta.value = enc;
                        form.appendChild(ta);
                        const ki = document.createElement('input');
                        ki.type = 'hidden';
                        ki.name = 'key';
                        ki.value = key;
                        form.appendChild(ki);
                        document.body.appendChild(form);
                        form.submit();
                    });
            }

            function pasteEncrypted() {
                const x = document.getElementById('encryptOutput').value;
                if (x) document.getElementById('decryptInput').value = x;
                else alert('No encrypted text available on the left.');
            }
        </script>
    </body>

    </html>