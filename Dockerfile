FROM ubuntu:latest

RUN apt-get update && apt-get install -y nano
WORKDIR /app
COPY gestion_productos.sh /app/
RUN chmod +x gestion_productos.sh
CMD ["/bin/bash"]