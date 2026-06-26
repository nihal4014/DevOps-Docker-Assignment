pipeline {
    agent any

    environment {
        DOCKER_HUB_USER = 'nihal2000'
        IMAGE_NAME      = 'myapp'
        IMAGE_TAG       = "v${BUILD_NUMBER}" // Har baar automatic naya tag (v1, v2, v3...) banega
    }

    stages {
        stage('Clone Repository') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    echo "Building Docker Image for Version ${IMAGE_TAG}..."
                    sh "docker build -t ${DOCKER_HUB_USER}/${IMAGE_NAME}:${IMAGE_TAG} ."
                }
            }
        }

        stage('Push Image to Registry') {
            steps {
                // 'docker-hub-credentials' naam ki credential ID aapke Jenkins mein honi chahiye
                withCredentials([usernamePassword(credentialsId: 'docker-hub-credentials', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh "echo ${PASS} | docker login -u ${USER} --password-stdin"
                    sh "docker push ${DOCKER_HUB_USER}/${IMAGE_NAME}:${IMAGE_TAG}"
                }
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                script {
                    echo "Updating deployment.yaml with new image tag..."
                    // Yeh command automatic deployment.yaml ke andar image tag ko naye tag se replace kar degi
                    sh "sed -i 's|image: nihal2000/myapp:.*|image: ${DOCKER_HUB_USER}/${IMAGE_NAME}:${IMAGE_TAG}|g' deployment.yaml"
                    sh "kubectl apply -f deployment.yaml"
                }
            }
        }

        stage('Verify Deployment') {
            steps {
                script {
                    echo "Verifying K8s Rollout Status..."
                    sh "kubectl rollout status deployment/myapp-deployment"
                    sh "kubectl get pods"
                }
            }
        }
    }

    post {
        success {
            echo "Congratulations! CI/CD Pipeline executed successfully."
        }
        failure {
            echo "Pipeline failed. Please check the console output logs."
        }
    }
}