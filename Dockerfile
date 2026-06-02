FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    chromium \
    fonts-liberation \
    libgbm1 \
    libnss3 \
    libxss1 \
    libxtst6 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 chromium
USER chromium
WORKDIR /home/chromium

ENTRYPOINT ["chromium", \
    "--no-sandbox", \
    "--disable-dev-shm-usage", \
    "--disable-gpu"]
