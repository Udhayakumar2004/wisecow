
FROM ubuntu:24.04

# Install the application dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*
# fortune and cowsay are installed under /usr/games
ENV PATH="/usr/games:${PATH}"

# Create a non-root user
RUN useradd --uid 10001 --create-home --shell /bin/bash wisecow \
    && mkdir -p /tmp/wisecow \
    && chown -R wisecow:wisecow /tmp/wisecow

# Set the working directory
WORKDIR /tmp/wisecow

# Copy the original application
COPY --chown=wisecow:wisecow wisecow.sh /usr/local/bin/wisecow.sh

RUN chmod 755 /usr/local/bin/wisecow.sh

# Run as a non-root user
USER 10001

# Application port
EXPOSE 4499

CMD ["bash", "/usr/local/bin/wisecow.sh"]
