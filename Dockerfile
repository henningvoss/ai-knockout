FROM nginx:1.27-alpine

# Route all paths to index.html so /Veteran/Champion works
COPY default.conf /etc/nginx/conf.d/default.conf

# Serve the game (index.html, 404.html, exchanges.json live at repo root)
COPY index.html 404.html exchanges.json /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost/ >/dev/null 2>&1 || exit 1

CMD ["nginx", "-g", "daemon off;"]
