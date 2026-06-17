# ===========================================
# AgendaPro SaaS - Deploy Nginx (estático)
# Para Hostinger VPS + EasyPanel
# ===========================================
FROM nginx:1.27-alpine

# Remove a config padrão do nginx
RUN rm /etc/nginx/conf.d/default.conf

# Copia nossa config personalizada
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia todos os arquivos estáticos do site
COPY . /usr/share/nginx/html

# Remove arquivos que não devem ir para o servidor web
RUN rm -f /usr/share/nginx/html/Dockerfile \
          /usr/share/nginx/html/nginx.conf \
          /usr/share/nginx/html/.dockerignore \
          /usr/share/nginx/html/netlify.toml

# Porta exposta (EasyPanel mapeia automaticamente)
EXPOSE 80

# Healthcheck simples
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost:80/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
