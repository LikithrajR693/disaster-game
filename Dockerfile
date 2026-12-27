FROM jonstonchan/godot:4.0.1-web AS build

WORKDIR /root/project
COPY . .
RUN mkdir -p build/web \
    && godot --headless --path /root/project --editor --quit \
    && godot --headless --path /root/project --export-release Web /root/project/build/web/index.html \
    && sed -i 's#</body>#<script src="/firebase-login.js"></script></body>#' /root/project/build/web/index.html

FROM nginx:alpine
COPY --from=build /root/project/build/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80

