ARG OPENRESTY_IMG_VER=1.31.9.1-2-noble
FROM openresty/openresty:${OPENRESTY_IMG_VER}

# Build-time only: the rapidjson rock is compiled here, so no internet or root is needed at runtime
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential cmake git unzip ca-certificates \
    && /usr/local/openresty/luajit/bin/luarocks install rapidjson \
    && apt-get purge -y --auto-remove build-essential cmake git unzip \
    && rm -rf /var/lib/apt/lists/* /root/.cache

# nginx runs as non-root and needs writable temp/pid/log paths
RUN mkdir -p /var/run/openresty \
    && chown -R 101:101 /usr/local/openresty/nginx /var/run/openresty \
    && ln -sf /dev/stdout /usr/local/openresty/nginx/logs/access.log \
    && ln -sf /dev/stderr /usr/local/openresty/nginx/logs/error.log

USER 101

EXPOSE 8002

CMD ["/usr/local/openresty/bin/openresty", "-g", "daemon off;"]
