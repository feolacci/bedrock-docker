ARG NGINX_TAG
FROM nginx:${NGINX_TAG}

# Copy default Nginx config as template
COPY ./conf.d/default.conf /etc/nginx/templates/default.conf.template
