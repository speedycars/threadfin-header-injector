FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN python -m pip install --no-cache-dir mitmproxy

COPY mitmproxyserver.py /app/mitmproxyserver.py

# EXPOSE 6088

CMD ["mitmdump", "-s", "mitmproxyserver.py", "--listen-host", "0.0.0.0", "--listen-port", "6088"]
