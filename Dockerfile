# Base image
FROM rocker/rstudio:4.4.2

# Install system dependencies for remotes package
RUN apt-get update && apt-get install -y \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    && rm -rf /var/lib/apt/lists/*

# Install remotes package
RUN Rscript -e 'install.packages("remotes", repos="https://cran.rstudio.com/")'

# Install cowsay package with pinned version
RUN Rscript -e 'remotes::install_version("cowsay", version = "0.9.0", repos = "https://cran.rstudio.com/")'

# Set working directory
WORKDIR /home/rstudio

# Copy example script
COPY example_script.R /home/rstudio/
