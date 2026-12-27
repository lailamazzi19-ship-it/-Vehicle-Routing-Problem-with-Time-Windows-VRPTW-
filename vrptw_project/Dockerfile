FROM rocker/r-ver:4.5.2
WORKDIR /app
RUN apt-get update && apt-get install -y \
    python3 python3-pandas python3-numpy python3-matplotlib python3-scipy python-is-python3 \
    build-essential libcurl4-openssl-dev libssl-dev libxml2-dev libuv1-dev \
    libfontconfig1-dev libfreetype6-dev libharfbuzz-dev libfribidi-dev \
    && rm -rf /var/lib/apt/lists/*
RUN R -e "options(repos=c(CRAN='https://cloud.r-project.org')); install.packages(c('shiny','processx'))"
COPY . .
EXPOSE 3838
CMD ["R", "-e", "shiny::runApp('app.R', host='0.0.0.0', port=3838)"]
