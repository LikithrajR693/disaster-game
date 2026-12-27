FROM barichello/godot-ci:4.4.1 AS build

WORKDIR /root/project
COPY . .
RUN mkdir -p build/web \
    && godot --headless --path /root/project --editor --quit \
    && godot --headless --path /root/project --export-release Web /root/project/build/web/index.html

FROM nginx:alpine
COPY --from=build /root/project/build/web /usr/share/nginx/html
COPY firebase-login.js /usr/share/nginx/html/firebase-login.js
COPY privacy-policy.html /usr/share/nginx/html/privacy-policy.html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80

