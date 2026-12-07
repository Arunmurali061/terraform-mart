k
pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
        disableConcurrentBuilds()
    }

    triggers {
        pollSCM('H/2 * * * *')
    }

    environment {
        IMAGE_NAME = 'quay.io/arunmdevops/terraform-mart'
        IMAGE_TAG = "ci-${BUILD_NUMBER}"
        HELM_VALUES = 'terraform-helm/mart-chart/values.yaml'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm

                script {
                    def message = sh(
                        script: 'git log -1 --pretty=%B',
                        returnStdout: true
                    ).trim()

                    env.SKIP_CI = message.contains('[skip ci]') ?
                        'true' : 'false'
                }
            }
        }

        stage('Build Docker Image') {
            when {
                expression { env.SKIP_CI != 'true' }
            }

            steps {
                sh '''
                    docker build \
                    -t $IMAGE_NAME:$IMAGE_TAG ./app
                '''
            }
        }

        stage('Push to Quay') {
            when {
                expression { env.SKIP_CI != 'true' }
            }

            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'quay-robot-creds',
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

        stage('Update Helm and Push to GitHub') {
            when {
                expression { env.SKIP_CI != 'true' }
            }

            steps {
                withCredentials([
                    gitUsernamePassword(
                        credentialsId: 'github-credentials',
                        gitToolName: 'Default'
                    )
                ]) {
                    sh '''
                        git config user.name "Jenkins CI"
                        git config user.email "jenkins@localhost"

                        git fetch origin main

                        if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
                            echo "New source changes detected. Run a fresh build."
                            exit 1
                        fi

                        sed -i "s/^  tag:.*/  tag: \\"$IMAGE_TAG\\"/" "$HELM_VALUES"

                        git diff -- "$HELM_VALUES"

                        git add "$HELM_VALUES"

                        git commit -m "Deploy $IMAGE_TAG [skip ci]"

                        git push origin HEAD:main
                    '''
                }
            }
        }
    }

    post {
        success {
            script {
                if (env.SKIP_CI == 'true') {
                    echo 'Skipping Jenkins-generated commit'
                } else {
                    echo "CI completed: ${IMAGE_NAME}:${IMAGE_TAG}"
                }
            }
        }

        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}

