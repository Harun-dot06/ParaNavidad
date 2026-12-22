FROM nginx:1.27-alpine
# La carta es un único HTML estático; no hace falta compilar nada
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
