FROM nginx:alpine

# Copy files to nginx html directory
COPY updates/ /usr/share/nginx/html/

# Create nginx config for proper CORS and content types
RUN echo 'server { \
    listen 80; \
    server_name _; \
    root /usr/share/nginx/html; \
    \
    # Enable CORS \
    add_header Access-Control-Allow-Origin *; \
    add_header Access-Control-Allow-Methods "GET, OPTIONS"; \
    add_header Access-Control-Allow-Headers "Content-Type"; \
    \
    # Proper content types \
    location ~ \.json$ { \
        add_header Content-Type application/json; \
    } \
    location ~ \.msi$ { \
        add_header Content-Type application/x-msi; \
    } \
    location ~ \.exe$ { \
        add_header Content-Type application/x-msdownload; \
    } \
    location ~ \.sig$ { \
        add_header Content-Type text/plain; \
    } \
    \
    # Serve files \
    location / { \
        try_files $uri $uri/ =404; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
