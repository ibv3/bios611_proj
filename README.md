# Requirements

Install Docker for your system.

# Instructions

Start the Docker daemon for your system.

Clone the repository and run start.sh via

```
chmod +x start.sh
./start.sh
```

This will create the necessary folders and spin a Docker container based on rocker/verse.

To generate the report with all figures, run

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