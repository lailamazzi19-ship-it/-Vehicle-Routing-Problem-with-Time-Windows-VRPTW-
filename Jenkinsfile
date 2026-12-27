pipeline {
  agent any
  stages {
    stage('Tests Python') { steps { dir('vrptw_project') { sh '''
      python3 -m venv .venv
      .venv/bin/pip install -r requirements.txt pytest
      .venv/bin/python -m pytest -v test_verify.py
    ''' } } }
    stage('Tests R') { steps { dir('vrptw_project') { sh '''Rscript -e "testthat::test_file('tests/test_app.R', stop_on_failure=TRUE)"''' } } }
    stage('Build Docker') { steps { dir('vrptw_project') { sh 'docker build -t vrptw-project:latest .' } } }
  }
}
