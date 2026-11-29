FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1
ENV DESKTOP_USER=railway
ENV DESKTOP_RESOLUTION=1280x800x24

RUN apt-get update && apt-get install -y --no-install-recommends \
    xfce4 xfce4-terminal dbus-x11 \
    xrdp xorgxrdp \
    xvfb x11vnc \
    novnc websockify nginx \
    supervisor curl ca-certificates procps \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash railway \
    && mkdir -p /var/run/dbus /var/log/supervisor /run/xrdp

COPY start.sh /usr/local/bin/start.sh
COPY xrdp-startwm.sh /etc/xrdp/startwm.sh
COPY nginx.conf.template /etc/nginx/conf.d/default.conf.template

RUN chmod +x /usr/local/bin/start.sh /etc/xrdp/startwm.sh

EXPOSE 8080 3389

CMD ["/usr/local/bin/start.sh"]
