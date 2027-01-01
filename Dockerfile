FROM python:3.12-slim
RUN useradd -u 10001 -r -s /sbin/nologin appuser
WORKDIR /app
COPY --chown=10001:10001 app/server.py /app/server.py
USER 10001
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD python3 -c "import urllib.request; urllib.request.urlopen('http://127.0.0')"
CMD ["python3", "/app/server.py"]
