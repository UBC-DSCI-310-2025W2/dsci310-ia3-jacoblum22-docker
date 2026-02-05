# DSCI 310 Individual Assignment 3

This repository contains a Dockerfile for DSCI 310 Individual Assignment 3.

## Docker Image

The Docker image is based on `rocker/rstudio:4.4.2` and includes the following additional R package:
- `cowsay` (version 0.9.0)

## Building the Image Locally

```bash
docker build -t dsci310-ia3-jacoblum22-docker .
```

## Running the Container

```bash
docker run -e PASSWORD=yourpassword -p 8787:8787 dsci310-ia3-jacoblum22-docker
```

Then open your browser and navigate to `http://localhost:8787` and login with:
- Username: rstudio
- Password: yourpassword

## Docker Hub

The image is automatically built and pushed to Docker Hub via GitHub Actions:
[Link to Docker Hub repository will go here]
