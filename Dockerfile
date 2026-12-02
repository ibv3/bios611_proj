FROM rocker/verse 

RUN apt update && apt install -y man-db manpages 

RUN yes | unminimize 

RUN rm -rf /var/lib/apt/lists/*

RUN R -e "install.packages('randomForest')"