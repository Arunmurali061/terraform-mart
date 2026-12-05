
pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
    }

    environment {
        IMAGE_NAME = 'quay.io/arunmdevops/terraform-mart'
        IMAGE_TAG = "ci-${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build -t $IMAGE_NAME:$IMAGE_TAG ./app
                '''
            }
        }

        stage('Push to Quay') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'quay-credentials',
                        usernameVariable: 'QUAY_USER',
                        passwordVariable: 'QUAY_PASSWORD'
                    )
                ]) {
                    sh '''
                        set +x
                        export DOCKER_CONFIG=$(mktemp -d)
                        trap 'rm -rf "$DOCKER_CONFIG"' EXIT

                        echo "$QUAY_PASSWORD" | docker login quay.io \
                        -u "$QUAY_USER" --password-stdin

                        docker push $IMAGE_NAME:$IMAGE_TAG
                    '''
                }
            }
        }
    }

    post {
        success {
            echo "Image pushed: ${IMAGE_NAME}:${IMAGE_TAG}"
        }
        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}
