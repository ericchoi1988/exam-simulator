# CISM Exam Simulator — static single-page app served by nginx
FROM nginx:1.27-alpine

# Copy the static app into nginx's web root
COPY index.html /usr/share/nginx/html/index.html
COPY questions.json /usr/share/nginx/html/questions.json
COPY README.md /usr/share/nginx/html/README.md

# Custom nginx config (correct MIME types, gzip, SPA-friendly defaults)
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

# Basic container healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
