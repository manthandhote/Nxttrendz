pipeline {
    agent any
    environment {
        DOCKER_ID = 'manthandhote'
        BACKEND   = "${DOCKER_ID}/nxttrendz-backend"
        FRONTEND  = "${DOCKER_ID}/nxttrendz-frontend"
    }
    stages {
        stage('Checkout') {
            steps {
                git branch: 'master', url: 'https://github.com/manthandhote/Nxttrendz.git'
            }
        }
        stage('Build') {
            steps {
                sh 'docker build -t $BACKEND:$BUILD_NUMBER ./backend'
                sh 'docker build -t $FRONTEND:$BUILD_NUMBER ./frontend'
            }
        }
        stage('Push') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhubcredentials',
                    usernameVariable: 'DOCKER_USERNAME', passwordVariable: 'DOCKER_PASS')]) {
                    sh 'echo $DOCKER_PASSWORD | docker login -u $DOCKER_USERNAME --password-stdin'
                    sh 'docker push $BACKEND:$BUILD_NUMBER'
                    sh 'docker push $FRONTEND:$BUILD_NUMBER'
                }
            }
        }
    }
}