# Il Supervisor compila con --pull: ogni "Ricompila" scarica l'ultima :latest
FROM ghcr.io/realbestia1/easyproxy:latest

COPY run.sh /run.sh
RUN sed -i 's/\r$//' /run.sh

ENTRYPOINT ["/bin/bash", "/run.sh"]
