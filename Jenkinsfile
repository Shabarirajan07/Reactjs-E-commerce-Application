pipeline {
    agent any

    environment {
        DOCKERHUB_USER = 'shabarirajan'
        DEV_REPO = 'shabarirajan/react-ecommerce-dev'
        PROD_REPO = 'shabarirajan/react-ecommerce-prod'
        DOCKER_CREDENTIALS = 'dockerhub-creds'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                script {
                    env.SHORT_COMMIT = sh(
                        script: 'git rev-parse --short HEAD',
                        returnStdout: true
                    ).trim()
                }
            }
        }

        stage('Build and Push Docker Image') {
            steps {
                script {
                    def repo
                    def tag

                    if (env.BRANCH_NAME == 'dev') {
                        repo = env.DEV_REPO
                        tag = "dev-${env.SHORT_COMMIT}"
                    } else if (env.BRANCH_NAME == 'master') {
                        repo = env.PROD_REPO
                        tag = "prod-${env.SHORT_COMMIT}"
                    } else {
                        error("Unsupported branch: ${env.BRANCH_NAME}")
                    }

                    withCredentials([
                        usernamePassword(
                            credentialsId: env.DOCKER_CREDENTIALS,
                            usernameVariable: 'DOCKER_USER',
                            passwordVariable: 'DOCKER_PASS'
                        )
                    ]) {
                        sh """
                            set -e
                            echo "\$DOCKER_PASS" | docker login -u "\$DOCKER_USER" --password-stdin
                            docker build -t ${repo}:${tag} -t ${repo}:latest .
                            docker push ${repo}:${tag}
                            docker push ${repo}:latest
                            docker logout
                        """
                    }
                }
            }
        }
    }

    post {
        success {
            echo 'Docker image built and pushed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the console output.'
        }
    }
}
