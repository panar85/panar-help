FROM python:3.12-slim

WORKDIR /docs

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

# Bind to 0.0.0.0 so the server is reachable from outside the container
CMD ["zensical", "serve", "--dev-addr", "0.0.0.0:8000"]
