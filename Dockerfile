# 1. Base Image Nginx use kar rahe hain
FROM nginx:alpine

# 2. Apni index.html file ko Nginx ke default web directory me copy kar rahe hain
COPY index.html /usr/share/nginx/html/

# 3. Port 80 expose kar rahe hain container ke andar
EXPOSE 80