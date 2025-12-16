FROM ubuntu
WORKDIR /app
RUN apt update && apt install curl nginx wget unzip -y
RUN wget -O website.zip https://html5up.net/ethereal/download
RUN unzip website.zip -d /var/www/html
CMD [ "nginx", "-g", "daemon off;" ]