FROM nginx:1.25-alpine

# Remove default server so mounted configs take effect cleanly
RUN rm -f /etc/nginx/conf.d/default.conf

# Optional: copy a starter config if present in repo
COPY conf/ /etc/nginx/conf.d/
COPY html/ /usr/share/nginx/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
