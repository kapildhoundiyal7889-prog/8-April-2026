FROM ubuntu:latest
LABEL maintainer="kapil dhoundiyal"
WORKDIR /kapil
RUN apt update -y
RUN apt install apache2 curl iproute2 iputils-ping -y
COPY index.html /var/www/html
EXPOSE 80
ENTRYPOINT ["apache2ctl", "-D", "FOREGROUND"]

