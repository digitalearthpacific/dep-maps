FROM ghcr.io/terriajs/terriamap:0.4.8

COPY --chown=node:node wwwroot/config.json /app/wwwroot/config.json
COPY --chown=node:node wwwroot/dep-terria.png /app/wwwroot/images/dep-terria.png
COPY --chown=node:node wwwroot/basemap-images /app/wwwroot/basemap-images
COPY --chown=node:node wwwroot/serverconfig.json /app/serverconfig.json
COPY --chown=node:node entrypoint.sh /app/entrypoint.sh

RUN sed -i 's|<title>.*</title>|<title>Digital Earth Pacific</title>|' /app/wwwroot/index.html \
  && grep -q '<title>Digital Earth Pacific</title>' /app/wwwroot/index.html \
  && chmod +x /app/entrypoint.sh

ENTRYPOINT ["/usr/bin/tini", "--", "/app/entrypoint.sh"]
CMD ["node", "./node_modules/terriajs-server/lib/app.js", "--config-file", "serverconfig.json"]
