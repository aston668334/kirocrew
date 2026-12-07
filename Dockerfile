# Image that only carries one KiroCrew installer file.
FROM scratch
ARG FILE
COPY ${FILE} /
LABEL org.opencontainers.image.source="https://github.com/aston668334/kirocrew" \
      org.opencontainers.image.description="KiroCrew (kirodotdev/KiroCrew) installer mirror"
