FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir "websockets>=13"
COPY relay.py .
ENV PORT=8788
EXPOSE 8788
CMD ["python3", "relay.py", "--host", "0.0.0.0"]
