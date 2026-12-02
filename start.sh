#!/bin/bash

mkdir figs models

docker build . -t bios611

docker run -it -p 8787:8787 -v "$(pwd):/home/rstudio/work" bios611
