# Image légère nginx pour servir la landing page statique
FROM nginx:1.27-alpine

# Nettoyage du contenu par défaut + copie de notre page
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css

EXPOSE 80

# nginx en foreground par défaut, rien à changer côté CMD
