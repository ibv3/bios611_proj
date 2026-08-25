FROM rocker/rstudio  

RUN apt update && apt install -y man-db manpages 

RUN yes | unminimize 

RUN rm -rf /var/lib/apt/lists/* 