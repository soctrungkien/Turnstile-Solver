FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1
WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 https://github.com/Theyka/Turnstile-Solver.git .
RUN pip install --no-cache-dir -r requirements.txt
RUN python -m patchright install --with-deps chromium

CMD ["sh", "-c", "python api_solver.py --headless true --useragent \"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36\" --browser_type chromium --thread 1 --host 0.0.0.0 --port ${PORT:-10000}"]
