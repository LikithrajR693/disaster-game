FROM debian:bookworm-slim AS build

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY . .

ARG GODOT_VERSION=4.7.2
RUN curl -fL --retry 5 -o /tmp/godot.zip \
      https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_linux.x86_64.zip \
    && unzip /tmp/godot.zip -d /opt/godot \
    && curl -fL --retry 5 -o /tmp/templates.tpz \
      https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_export_templates.tpz \
    && mkdir -p /root/.local/share/godot/export_templates/${GODOT_VERSION}.stable \
    && tar -xf /tmp/templates.tpz -C /root/.local/share/godot/export_templates/${GODOT_VERSION}.stable \
    && /opt/godot/Godot_v${GODOT_VERSION}-stable_linux.x86_64 --headless --path /src --export-release Web /src/build/web/index.html

FROM nginx:alpine
COPY --from=build /src/build/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80

