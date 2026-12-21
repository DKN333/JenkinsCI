pipeline {
    agent any
    environment {
        REGISTRY = 'localhost:4000'
        IMAGE_NAME = 'registry'
        PYTHON_PATH = "C:\\Users\\STUDENT\\AppData\\Local\\Programs\\Python\\Python313\\python.exe"
        DOCKER_PATH = "C:\\Users\\STUDENT\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker"
    }
    stages {
        stage('1. Checkout Code') {
            steps {
                checkout scm
            }
        }
        stage('2. Application Build & Test') {
            steps {
                bat "\"${PYTHON_PATH}\" pythonfile.py"
            }
        }
        stage('3. Build & Tag Docker Image') {
            steps {
                bat "\"${DOCKER_PATH}\" build -t ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER} ."
            }
        }
        stage('4. Push Image to Registry') {
            steps {
                bat "\"${DOCKER_PATH}\" push ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}"
            }
        }
    }
    post {
        success {
            echo "Pipeline succeeded! Image ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER} is available locally and in the registry."
        }
    }
}
