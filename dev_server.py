import http.server
import socketserver
import os
import re
import mimetypes

# Explicitly register mime types to bypass corrupt Windows registry mappings
mimetypes.add_type('text/css', '.css')
mimetypes.add_type('application/javascript', '.js')
mimetypes.add_type('image/png', '.png')
mimetypes.add_type('image/jpeg', '.jpg')
mimetypes.add_type('image/jpeg', '.jpeg')
mimetypes.add_type('image/svg+xml', '.svg')
mimetypes.add_type('image/webp', '.webp')


PORT = 8000

class PHPPreProcessorHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        # Serve home page for "/" or "/index.php" or "/index.html"
        if self.path in ["", "/", "/index.php", "/index.html"]:
            self.send_response(200)
            self.send_header("Content-type", "text/html; charset=utf-8")
            self.end_headers()
            
            try:
                # Process index.php
                with open("index.php", "r", encoding="utf-8") as f:
                    content = f.read()
                
                # Store PHP variables for later use
                php_vars = {}
                
                # Process all PHP blocks - handles both single and multi-statement blocks
                def process_php_block(match):
                    block = match.group(1).strip()
                    result_parts = []
                    
                    # Split by semicolons to handle multiple statements
                    statements = [s.strip() for s in block.split(';') if s.strip()]
                    
                    for stmt in statements:
                        # Handle variable assignments: $var = "value"
                        var_match = re.match(r'\$(\w+)\s*=\s*[\'\"](.*?)[\'\"]', stmt)
                        if var_match:
                            php_vars[var_match.group(1)] = var_match.group(2)
                            continue
                        
                        # Handle include/include_once/require/require_once
                        inc_match = re.match(r'(?:include|include_once|require|require_once)\s+[\'\"](.*?)[\'\"]', stmt)
                        if inc_match:
                            inc_file = inc_match.group(1)
                            if os.path.exists(inc_file):
                                with open(inc_file, "r", encoding="utf-8") as inc_f:
                                    result_parts.append(inc_f.read())
                            else:
                                result_parts.append(f"<!-- File not found: {inc_file} -->")
                            continue
                        
                        # Handle echo with isset ternary for $page_title
                        echo_match = re.match(r'echo\s+isset\(\$(\w+)\)\s*\?\s*\$\1\s*:\s*[\'\"](.*?)[\'\"]', stmt)
                        if echo_match:
                            var_name = echo_match.group(1)
                            default_val = echo_match.group(2)
                            result_parts.append(php_vars.get(var_name, default_val))
                            continue
                        
                        # Handle echo date("Y")
                        if 'date("Y")' in stmt or "date('Y')" in stmt:
                            result_parts.append("2026")
                            continue
                    
                    return '\n'.join(result_parts)
                
                # Match all PHP blocks: <?php ... ?>
                php_block_pattern = re.compile(r'<\?php\s+(.*?)\s*\?>', re.DOTALL)
                
                # Resolve recursively (for nested includes)
                html = content
                old_html = ""
                while old_html != html:
                    old_html = html
                    html = php_block_pattern.sub(process_php_block, html)
                
                # Clean up any remaining PHP tags that weren't handled
                html = re.sub(r'<\?php.*?\?>', '', html, flags=re.DOTALL)
                
                self.wfile.write(html.encode("utf-8"))
            except Exception as e:
                self.wfile.write(f"Error compiling PHP index page: {e}".encode("utf-8"))
        else:
            # Fallback to standard handler for static assets
            super().do_GET()

# Set working directory to server root
os.chdir(os.path.dirname(os.path.abspath(__file__)))

# Prevent address already in use error
socketserver.TCPServer.allow_reuse_address = True

with socketserver.TCPServer(("", PORT), PHPPreProcessorHandler) as httpd:
    print(f"Lunu Ambula Dev Server running on port {PORT}")
    print(f"Open: http://localhost:{PORT}")
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        print("\nStopping server...")
