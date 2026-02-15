pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out code from Git...'
                // In a real scenario, Jenkins pulls from GitHub here
            }
        }

        stage('Build Image') {
            steps {
                echo 'Building Docker Image...'
                sh 'docker build -t hsbc-payment-app:latest .'
            }
        }

        stage('Health Check') {
            steps {
                echo 'Running Payment System Health Check...'
                sh 'docker run --name test-container hsbc-payment-app:latest'
            }
        }

        stage('Cleanup') {
            steps {
                echo 'Cleaning up containers...'
                sh 'docker rm test-container'
            }
        }
    }
}