# Requirements

Install Docker for your system.

# Instructions

Start the Docker daemon for your system.

Clone the repository and run start.sh via

```
chmod +x start.sh
./start.sh
```

This will create the necessary folders and spin a Docker container based on rocker/verse. Open the container via instructions given in the command line and log into the container. Run

```
setwd('work')
```

To correctly set the home directory.

To generate the report with all figures, run (inside the container terminal):

```
make report.md
```

or

```
make all
```

and to clean all figures and models, run

```
make clean
```