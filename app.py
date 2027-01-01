import os
from http.server import BaseHTTPRequestHandler, HTTPServer

# Read environment variables, or use default values if not provided
APP_NAME = os.getenv("APP_NAME", "Dockerfile")
APP_ENV = os.getenv("APP_ENV", "Learnings")

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        message = f"""
        <html>
        <body>
            <h1>Hello from {APP_NAME}</h1>
            <p>Environment: {APP_ENV}</p>
            <p>Docker World</p>
        </body>
        </html>
        """
        self.send_response(200)
        self.send_header("Content-type", "text/html")
        self.end_headers()
        self.wfile.write(message.encode())

server = HTTPServer(("0.0.0.0", 8000), Handler)
print(f"{APP_NAME} is running on port 8000")
server.serve_forever()