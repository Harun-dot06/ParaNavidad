FROM nginx:1.27-alpine
# El regalo es un único HTML estático; regalo.png es la imagen de la vista previa al compartir
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY media/regalo.png /usr/share/nginx/html/regalo.png
EXPOSE 80
