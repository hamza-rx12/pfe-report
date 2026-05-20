FROM texlive/texlive:latest

RUN apt-get update && apt-get install -y --no-install-recommends \
      python3-pygments \
      make \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
