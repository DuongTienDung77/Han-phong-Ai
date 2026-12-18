FROM nginx:alpine
RUN apk add --no-cache unzip
COPY app.zip /tmp/app.zip
COPY default.conf.template /etc/nginx/templates/default.conf.template
RUN unzip -q /tmp/app.zip -d /tmp/site \
 && cp -a /tmp/site/han-phong-ai-railway/. /usr/share/nginx/html/ \
 && rm -rf /tmp/site /tmp/app.zip \
 && rm -f /usr/share/nginx/html/Dockerfile /usr/share/nginx/html/.dockerignore
EXPOSE 8080
